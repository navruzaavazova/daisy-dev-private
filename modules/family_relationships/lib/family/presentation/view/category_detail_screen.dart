import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/category_detail.dart';
import 'package:family_relationships/family/presentation/router/category_detail_router.dart';
import 'package:flutter/material.dart';

/// Category detail (e.g. "Family") — header stats + members list. UI-only for
/// now; [_detail] is placeholder data until a GetCategoryDetail use case/bloc
/// is wired.
class CategoryDetailScreen extends StatelessWidget {
  const CategoryDetailScreen({required this.title, required this.router, super.key});

  /// Relationship category label shown in the top bar (e.g. "Family").
  final String title;
  final CategoryDetailRouter router;

  // TODO(api): replace with data from a GetCategoryDetail use case/bloc keyed
  // by [title]/category id.
  static const _detail = CategoryDetail(
    interactionPercent: 70,
    lastContact: 'Jan 22',
    spend: '05/W',
    members: [
      CategoryMember(name: 'Martin William', title: 'Spending quality time'),
      CategoryMember(name: 'Emma Johnson', title: 'Travel planning'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: title,
        onBackPressed: () => router.back(context),
        icon: Icon(
          Icons.more_horiz,
          size: 22.sp,
          color: colors.textColors.textStaticBlack,
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _StatsRow(detail: _detail),
              SizedBox(height: 28.h),
              _MembersHeader(
                count: _detail.members.length,
                onAddTap: () =>
                    router.navigateToAddPerson(context, categoryTitle: title),
              ),
              SizedBox(height: 14.h),
              ..._detail.members.map((m) => Padding(
                    padding: EdgeInsets.only(bottom: 14.h),
                    child: _MemberCard(member: m),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.detail});

  final CategoryDetail detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            value: '${detail.interactionPercent}%',
            label: 'Interaction',
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _StatCard(value: detail.lastContact, label: 'Last Contact'),
        ),
        SizedBox(width: 12.w),
        Expanded(child: _StatCard(value: detail.spend, label: 'Spend')),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: textStyles.heading.cDSBHead30.copyWith(
                fontSize: 22.sp,
                color: colors.textColors.textStaticBlack,
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            style: textStyles.body.rBody14
                .copyWith(color: colors.textColors.textGrey700),
          ),
        ],
      ),
    );
  }
}

class _MembersHeader extends StatelessWidget {
  const _MembersHeader({required this.count, required this.onAddTap});

  final int count;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Members (${count.toString().padLeft(2, '0')})',
          style: textStyles.heading.cDSBHead30
              .copyWith(color: colors.textColors.textStaticBlack),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onAddTap,
          child: Text(
            'Add',
            style: textStyles.body.mBody20
                .copyWith(color: colors.textColors.textGrey700),
          ),
        ),
      ],
    );
  }
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.member});

  final CategoryMember member;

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
          _Avatar(member: member),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  member.name,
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
                  member.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.body.rBody14
                      .copyWith(color: colors.textColors.textGrey700),
                ),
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
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.member});

  final CategoryMember member;

  String get _initials {
    final parts =
        member.name.trim().split(' ').where((p) => p.isNotEmpty).toList();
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
        child: member.hasAvatar
            ? Image.network(
                member.avatarUrl!,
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
