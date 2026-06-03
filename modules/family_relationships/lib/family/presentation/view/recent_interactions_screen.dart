import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/recent_interaction_item.dart';
import 'package:family_relationships/family/presentation/router/recent_interactions_router.dart';
import 'package:flutter/material.dart';

/// Recent Interactions — interactions grouped by relationship type
/// (Family / Parents / Relatives). UI-only for now; [sections] is seeded with
/// placeholder data until the API is wired.
class RecentInteractionsScreen extends StatelessWidget {
  const RecentInteractionsScreen({required this.router, super.key});

  final RecentInteractionsRouter router;

  // TODO(api): replace with data from a GetRecentInteractions use case/bloc.
  static const _sections = <RecentInteractionSection>[
    RecentInteractionSection(
      title: 'Family',
      items: [
        RecentInteractionItem(
          name: 'Martin William',
          title: 'Spending quality time',
          date: 'Jan 20',
          time: '11.30 AM',
        ),
        RecentInteractionItem(
          name: 'Emma Johnson',
          title: 'Travel planning',
          date: 'Jan 20',
          time: '11.30 AM',
        ),
      ],
    ),
    RecentInteractionSection(
      title: 'Parents',
      items: [
        RecentInteractionItem(
          name: 'Sophia Williams',
          title: 'Caring conversations',
          date: 'Jan 20',
          time: '11.30 AM',
        ),
        RecentInteractionItem(
          name: 'Daniel Smith',
          title: 'Care & support',
          date: 'Jan 20',
          time: '11.30 AM',
        ),
      ],
    ),
    RecentInteractionSection(
      title: 'Relatives',
      items: [
        RecentInteractionItem(
          name: 'Martin Luis',
          title: 'Event coordination',
          date: 'Jan 20',
          time: '11.30 AM',
        ),
        RecentInteractionItem(
          name: 'Olivia Taylor',
          title: 'Important discussion',
          date: 'Jan 20',
          time: '11.30 AM',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final asset = Assets.icons;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: 'Recent Interaction',
        onBackPressed: () => router.back(context),
        icon: Padding(
          padding: const EdgeInsets.all(16),
          child: asset.icBell.svg(width: 20.w, height: 20.h),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView.builder(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
          itemCount: _sections.length,
          itemBuilder: (context, index) {
            final section = _sections[index];
            return _SectionView(
              section: section,
              onHeaderTap: () => router.navigateToCategoryDetail(
                context,
                title: section.title,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SectionView extends StatelessWidget {
  const _SectionView({required this.section, required this.onHeaderTap});

  final RecentInteractionSection section;
  final VoidCallback onHeaderTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onHeaderTap,
          child: Padding(
            padding: EdgeInsets.only(top: 12.h, bottom: 14.h),
            child: Text(
              section.title,
              style: context.themes.textStyles.heading.cDSBHead30
                  .copyWith(color: colors.textColors.textStaticBlack),
            ),
          ),
        ),
        ...section.items.map((item) => Padding(
              padding: EdgeInsets.only(bottom: 14.h),
              child: _InteractionCard(item: item),
            )),
      ],
    );
  }
}

class _InteractionCard extends StatelessWidget {
  const _InteractionCard({required this.item});

  final RecentInteractionItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Row(
        children: [
          _Avatar(item: item),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.body.mBody24.copyWith(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.body.rBody14
                      .copyWith(color: colors.textColors.textGrey700),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item.date,
                style: textStyles.body.mBody20.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.textColors.textStaticBlack,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                item.time,
                style: textStyles.body.rBody14
                    .copyWith(color: colors.textColors.textGrey700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.item});

  final RecentInteractionItem item;

  String get _initials {
    final parts =
        item.name.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }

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
        _initials,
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
        child: item.hasAvatar
            ? Image.network(
                item.avatarUrl!,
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
