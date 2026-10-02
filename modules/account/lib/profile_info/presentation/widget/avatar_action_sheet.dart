import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

enum AvatarAction { pickFromGallery, remove }

/// Avatar options on the edit profile screen. Returns the chosen
/// [AvatarAction], or `null` if dismissed.
Future<AvatarAction?> showAvatarActionSheet(BuildContext context) {
  final colors = context.themes.colors;

  return showModalBottomSheet<AvatarAction>(
    context: context,
    backgroundColor: colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => const _AvatarActionSheet(),
  );
}

class _AvatarActionSheet extends StatelessWidget {
  const _AvatarActionSheet();

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ActionTile(
              icon: Icons.photo_library_outlined,
              label: 'Choose from gallery',
              color: colors.textColors.textWarmBlack,
              onTap: () =>
                  Navigator.of(context).pop(AvatarAction.pickFromGallery),
            ),
            _ActionTile(
              icon: Icons.delete_outline,
              label: 'Remove photo',
              color: colors.textColors.textRed400,
              onTap: () => Navigator.of(context).pop(AvatarAction.remove),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
      leading: Icon(icon, color: color),
      title: Text(
        label,
        style: context.themes.textStyles.body.cDMBody16.copyWith(color: color),
      ),
      onTap: onTap,
    );
  }
}
