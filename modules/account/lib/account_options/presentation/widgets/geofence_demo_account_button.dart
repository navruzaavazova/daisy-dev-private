import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

import 'account_button.dart';

/// Account option for the hidden geofence demo (FeatureFlags.geofenceDemo).
class GeofenceDemoAccountButton extends StatelessWidget {
  const GeofenceDemoAccountButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    // Hidden debug entry (GEOFENCE_DEMO): intentionally not localized.
    return AccountButton(
      onTap: onTap,
      title: 'Geofence demo',
      // Short on purpose: AccountButton's text column is not flexible, ~200dp fit on 360dp screens.
      subtitle: 'Debug: zones & routes',
      icon: Icon(Icons.my_location, size: 24.w, color: color.bgColors.bgBlack),
    );
  }
}
