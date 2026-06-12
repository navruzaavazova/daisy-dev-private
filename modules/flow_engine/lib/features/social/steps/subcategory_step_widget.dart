import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/groups/groups.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

/// Subcategory step: the relationship groups are fetched from
/// `GET /relationships/groups/` and shown as tiles. Tapping one carries its
/// name (displayed) and id (for later steps) into the flow.
class SubcategoryStepWidget extends StatefulWidget {
  const SubcategoryStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<SubcategoryStepWidget> createState() => _SubcategoryStepWidgetState();
}

class _SubcategoryStepWidgetState extends State<SubcategoryStepWidget> {
  late final GroupsCubit _cubit;
  StreamSubscription<String>? _transcriptSub;

  @override
  void initState() {
    super.initState();
    _cubit = GroupsCubit(getGroups: GetIt.I<GetGroupsUseCase>())..load();
    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
  }

  @override
  void dispose() {
    _transcriptSub?.cancel();
    _cubit.close();
    super.dispose();
  }

  void _select(SocialGroup group, {InputSource source = InputSource.keyboard}) {
    widget.ctx.onSubmit(group, source: source);
  }

  // Voice path: match the spoken word against the loaded groups and select the
  // real group (with its id). Exact name first, then a loose contains-match.
  // No match → ignore, so the user can still tap a tile.
  void _handleTranscript(String transcript) {
    if (!mounted) return;
    final q = transcript.trim().toLowerCase();
    if (q.isEmpty) return;
    final groups = _cubit.state.groups;

    SocialGroup? match;
    for (final g in groups) {
      if (g.name.toLowerCase() == q) {
        match = g;
        break;
      }
    }
    if (match == null) {
      for (final g in groups) {
        final name = g.name.toLowerCase();
        if (q.contains(name) || name.contains(q)) {
          match = g;
          break;
        }
      }
    }
    if (match != null) _select(match, source: InputSource.voice);
  }

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;

    return BlocProvider<GroupsCubit>.value(
      value: _cubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 8.h, bottom: 28.h),
            child: Text(
              widget.ctx.config.question,
              textAlign: TextAlign.center,
              style: textStyles.body.sfRBody26.copyWith(
                color: textColors.textBrand900,
              ),
            ),
          ),
          BlocBuilder<GroupsCubit, GroupsState>(
            builder: (context, state) {
              if (state.isLoading) {
                return _StatusBox(
                  child: const ExcludeSemantics(
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              if (state.hasError) {
                return _StatusBox(
                  child: _RetryMessage(
                    message: state.error?.message ?? 'Could not load groups',
                    onRetry: _cubit.load,
                  ),
                );
              }
              if (state.isEmpty) {
                return const _StatusBox(child: Text('No groups yet'));
              }
              return _GroupsGrid(groups: state.groups, onSelect: _select);
            },
          ),
          SizedBox(height: 36.h),
        ],
      ),
    );
  }
}

class _GroupsGrid extends StatelessWidget {
  const _GroupsGrid({required this.groups, required this.onSelect});

  final List<SocialGroup> groups;
  final ValueChanged<SocialGroup> onSelect;

  @override
  Widget build(BuildContext context) {
    final containers = context.themes.colors.containerColors;
    final palette = <Color>[
      containers.lavender,
      containers.sage,
      containers.sky,
      containers.olive,
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 7.w,
        mainAxisSpacing: 7.h,
      ),
      itemCount: groups.length,
      itemBuilder: (context, index) {
        final group = groups[index];
        return CategoryTile(
          option: SocialCategoryOption(
            label: group.name,
            icon: _iconFor(group.name, index).svg(),
          ),
          color: palette[index % palette.length],
          onTap: () => onSelect(group),
        );
      },
    );
  }

  /// Design-system SVG for a group, derived from its name (the API's icon is
  /// ignored) — mirrors the family screen's relationship mapping. Unrecognised
  /// names cycle through the icon set so tiles stay distinct.
  SvgGenImage _iconFor(String name, int index) {
    final icons = Assets.icons;
    final n = name.toLowerCase();
    if (n.contains('family')) return icons.icFamily;
    if (n.contains('parent')) return icons.icParents;
    // Asset filename is misspelled `ic_firends.svg`, so the getter is icFirends.
    if (n.contains('friend')) return icons.icFirends;
    if (n.contains('relativ')) return icons.icRelatives;
    return [
      icons.icFamily,
      icons.icParents,
      icons.icFirends,
      icons.icRelatives,
    ][index % 4];
  }
}

class _StatusBox extends StatelessWidget {
  const _StatusBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.h,
      child: Center(child: child),
    );
  }
}

class _RetryMessage extends StatelessWidget {
  const _RetryMessage({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;
    return Column(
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
    );
  }
}

class SocialCategoryOption {
  final String label;
  final Widget icon;

  const SocialCategoryOption({required this.label, required this.icon});
}

class CategoryTile extends StatelessWidget {
  const CategoryTile({
    required this.option,
    required this.color,
    required this.onTap,
    super.key,
  });

  final SocialCategoryOption option;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;
    final radius = BorderRadius.circular(20.r);

    return Material(
      color: color,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 31.r,
                    backgroundColor: Colors.white.withValues(alpha: 0.45),
                    child: IconTheme(
                      data: IconThemeData(
                        color: textColors.textGrey900,
                        size: 24.sp,
                      ),
                      child: option.icon,
                    ),
                  ),
                  Icon(
                    Icons.more_horiz,
                    color: textColors.textBlack,
                    size: 20.sp,
                  ),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(left: 4.0),
                child: Text(
                  option.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.body.mBody24.copyWith(
                    fontSize: 16.sp,
                    color: textColors.textBlack,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
