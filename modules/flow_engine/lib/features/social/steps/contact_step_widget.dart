import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/connections/connections.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class ContactStepWidget extends StatefulWidget {
  const ContactStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<ContactStepWidget> createState() => _ContactStepWidgetState();
}

class _ContactStepWidgetState extends State<ContactStepWidget> {
  late final ConnectionsCubit _cubit;
  final ScrollController _scrollController = ScrollController();

  String? get _subcategory =>
      widget.ctx.config.extras['subcategory'] as String?;

  @override
  void initState() {
    super.initState();
    _cubit = ConnectionsCubit(
      getConnections: GetIt.I<GetConnectionsUseCase>(),
      type: RelationshipType.queryParamForLabel(_subcategory),
    )..load();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _cubit.close();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      _cubit.loadMore();
    }
  }

  void _select(ConnectionModel connection) {
    widget.ctx.onSubmit(
      Contact(
        id: connection.personId.toString(),
        name: connection.name,
        phone: connection.phone,
        email: connection.email,
      ),
      source: InputSource.keyboard,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;

    // Fixed-height list region — stable across item counts so the petal above
    // keeps a consistent size and the rows scroll within this window.
    final listHeight = MediaQuery.sizeOf(context).height * 0.46;

    return BlocProvider<ConnectionsCubit>.value(
      value: _cubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 8.h, bottom: 20.h),
            child: Text(
              widget.ctx.config.question,
              textAlign: TextAlign.center,
              style: textStyles.body.sfRBody26.copyWith(
                color: textColors.textBrand900,
              ),
            ),
          ),
          if (_subcategory != null)
            Padding(
              padding: EdgeInsets.only(left: 4.w, bottom: 12.h),
              child: Text(
                _subcategory!,
                style: textStyles.body.mBody24.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: textColors.textBlack,
                ),
              ),
            ),
          SizedBox(
            height: listHeight,
            child: BlocBuilder<ConnectionsCubit, ConnectionsState>(
              builder: (context, state) => _ConnectionsListView(
                state: state,
                scrollController: _scrollController,
                onSelect: _select,
                onRetry: _cubit.load,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectionsListView extends StatelessWidget {
  const _ConnectionsListView({
    required this.state,
    required this.scrollController,
    required this.onSelect,
    required this.onRetry,
  });

  final ConnectionsState state;
  final ScrollController scrollController;
  final ValueChanged<ConnectionModel> onSelect;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.isInitialLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.hasError && state.connections.isEmpty) {
      return _ErrorView(
        message: state.error?.message ?? 'Something went wrong',
        onRetry: onRetry,
      );
    }

    if (state.isEmpty) {
      return const _EmptyView();
    }

    final itemCount = state.connections.length + (state.hasNext ? 1 : 0);

    return ListView.separated(
      controller: scrollController,
      padding: EdgeInsets.zero,
      itemCount: itemCount,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        if (index >= state.connections.length) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        final connection = state.connections[index];
        return _ConnectionTile(
          connection: connection,
          onTap: () => onSelect(connection),
        );
      },
    );
  }
}

class _ConnectionTile extends StatelessWidget {
  const _ConnectionTile({required this.connection, required this.onTap});

  final ConnectionModel connection;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final radius = BorderRadius.circular(18.r);

    return Material(
      color: colors.bgColors.bgWeak50,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          child: Row(
            children: [
              _Avatar(connection: connection),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      connection.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.body.mBody24.copyWith(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                        color: colors.textColors.textBlack,
                      ),
                    ),
                    if (connection.subtitle.isNotEmpty) ...[
                      SizedBox(height: 2.h),
                      Text(
                        connection.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyles.body.sfRBody26.copyWith(
                          fontSize: 14.sp,
                          color: colors.textColors.textGrey700,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Icon(
                Icons.chevron_right,
                size: 22.sp,
                color: colors.textColors.textGrey700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.connection});

  final ConnectionModel connection;

  String get _initials {
    if(connection.name.isEmpty) return '?';
    final parts = connection.name
        .trim()
        .split(' ')
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final size = 48.r;
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: colors.containerColors.sage,
      child: Text(
        _initials,
        style: context.themes.textStyles.body.mBody24.copyWith(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: colors.textColors.textBlack,
        ),
      ),
    );
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: connection.hasAvatar
            ? Image.network(
                connection.avatar!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => fallback,
                loadingBuilder: (context, child, progress) =>
                    progress == null ? child : fallback,
              )
            : fallback,
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'No contacts found', //TODO(Rahim): add to locale
        style: context.themes.textStyles.body.sfRBody26.copyWith(
          fontSize: 16.sp,
          color: context.themes.colors.textColors.textGrey700,
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: textStyles.body.sfRBody26.copyWith(
              fontSize: 15.sp,
              color: textColors.textGrey700,
            ),
          ),
          SizedBox(height: 12.h),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
