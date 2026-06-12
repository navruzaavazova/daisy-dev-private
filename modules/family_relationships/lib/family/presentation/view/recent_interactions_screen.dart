import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/presentation/router/recent_interactions_router.dart';
import 'package:family_relationships/people/di/people_di_module.dart';
import 'package:family_relationships/people/domain/model/person.dart';
import 'package:family_relationships/people/presentation/bloc/people_picker_bloc.dart';
import 'package:flutter/material.dart';

/// Attendee picker for Plan Meet-up.
///
/// Backed by `GET /relationships/people/`: defaults to recently-touched people
/// first (so the common case is one tap) and a search bar reaches anyone in the
/// directory — including people last contacted long ago. Multi-select; the
/// chosen people are returned to the caller via
/// [RecentInteractionsRouter.confirm].
class RecentInteractionsScreen extends StatelessWidget {
  const RecentInteractionsScreen({
    required this.router,
    this.module = const PeopleDiModule(),
    super.key,
  });

  final RecentInteractionsRouter router;
  final PeopleDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<PeoplePickerBloc>(
        create: (_) => module.get<PeoplePickerBloc>(),
        builder: (_, bloc) => BlocProvider<PeoplePickerBloc>(
          create: (_) => bloc..add(const SearchPeopleEvent()),
          child: _PickerView(router: router),
        ),
      ),
    );
  }
}

class _PickerView extends StatefulWidget {
  const _PickerView({required this.router});

  final RecentInteractionsRouter router;

  @override
  State<_PickerView> createState() => _PickerViewState();
}

class _PickerViewState extends State<_PickerView> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  /// Ordered selection; [Person] dedupes by id.
  final List<Person> _selected = [];

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 240) {
      context.read<PeoplePickerBloc>().add(const LoadMorePeopleEvent());
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      context.read<PeoplePickerBloc>().add(SearchPeopleEvent(value));
    });
  }

  void _toggle(Person person) {
    setState(() {
      if (_selected.remove(person)) return;
      _selected.add(person);
    });
  }

  bool _isSelected(Person person) => _selected.contains(person);

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: 'Add Attendees',
        onBackPressed: () => widget.router.back(context),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 8.h),
              child: _SearchField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                onClear: () {
                  _searchController.clear();
                  _onSearchChanged('');
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<PeoplePickerBloc, PeoplePickerState>(
                builder: (context, state) {
                  if (state.isInitialLoading) {
                    return const Center(
                      child: ExcludeSemantics(child: CircularProgressIndicator()),
                    );
                  }
                  if (state.status.isError) {
                    return _Message(
                      text: 'Could not load people. Tap retry.',
                      onRetry: () => context
                          .read<PeoplePickerBloc>()
                          .add(SearchPeopleEvent(state.query)),
                    );
                  }
                  if (state.isEmpty) {
                    return _Message(
                      text: state.query.isEmpty
                          ? 'No people yet.'
                          : 'No one matches "${state.query}".',
                    );
                  }

                  return ListView.separated(
                    controller: _scrollController,
                    padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
                    itemCount: state.people.length + 1,
                    separatorBuilder: (_, __) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 4.h),
                          child: Text(
                            state.query.isEmpty ? 'Recent' : 'Results',
                            style: context.themes.textStyles.body.sbBody14
                                .copyWith(color: colors.textColors.textGrey700),
                          ),
                        );
                      }
                      final person = state.people[index - 1];
                      return _PersonRow(
                        person: person,
                        selected: _isSelected(person),
                        onTap: () => _toggle(person),
                      );
                    },
                  );
                },
              ),
            ),
            _BottomBar(
              count: _selected.length,
              onAdd: () => widget.router.confirm(context, _selected),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Row(
        children: [
          Icon(Icons.search,
              size: 20.sp, color: colors.textColors.textGrey700),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: textStyles.body.rBody14
                  .copyWith(color: colors.textColors.textStaticBlack),
              decoration: InputDecoration(
                isCollapsed: true,
                contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                border: InputBorder.none,
                hintText: 'Search people',
                hintStyle: textStyles.body.rBody14
                    .copyWith(color: colors.textColors.textGrey700),
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (_, value, __) => value.text.isEmpty
                ? const SizedBox.shrink()
                : GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onClear,
                    child: Icon(Icons.close,
                        size: 18.sp, color: colors.textColors.textGrey700),
                  ),
          ),
        ],
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.person,
    required this.selected,
    required this.onTap,
  });

  final Person person;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final accent = colors.textColors.textTertiary600;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: colors.bgColors.bgWhite,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: selected ? accent : colors.containerColors.strokeSoftBorder,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            _Avatar(person: person),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    person.displayName.isEmpty ? 'Unnamed' : person.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.body.mBody24.copyWith(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                      color: colors.textColors.textStaticBlack,
                    ),
                  ),
                  if (person.subtitle != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      person.subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.body.rBody14
                          .copyWith(color: colors.textColors.textGrey700),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: 8.w),
            _CheckCircle(selected: selected, accent: accent),
          ],
        ),
      ),
    );
  }
}

class _CheckCircle extends StatelessWidget {
  const _CheckCircle({required this.selected, required this.accent});

  final bool selected;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final size = 24.r;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? accent : colors.bgColors.bgWhite,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? accent : colors.textColors.textGrey700,
          width: 1.5,
        ),
      ),
      child: selected
          ? Icon(Icons.check, size: 15.sp, color: colors.bgColors.bgWhite)
          : null,
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final size = 52.r;
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: colors.containerColors.sage,
      child: Text(
        person.initials,
        style: context.themes.textStyles.body.mBody24.copyWith(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: colors.textColors.textStaticBlack,
        ),
      ),
    );

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: person.hasAvatar
            ? Image.network(
                person.avatarUrl!,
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

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.count, required this.onAdd});

  final int count;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 16.h),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWeak50,
        border: Border(
          top: BorderSide(color: colors.containerColors.strokeSoftBorder),
        ),
      ),
      child: PrimarySolidButton(
        label: count == 0 ? 'Add' : 'Add ($count)',
        // Nothing selected → nothing to add, so block the tap.
        state: count == 0 ? ButtonState.disabled : ButtonState.enabled,
        onPressed: onAdd,
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: textStyles.body.rBody16
                  .copyWith(color: colors.textColors.textGrey700),
            ),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 12.h),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onRetry,
              child: Text(
                'Retry',
                style: textStyles.body.sbBody14
                    .copyWith(color: colors.textColors.textTertiary600),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
