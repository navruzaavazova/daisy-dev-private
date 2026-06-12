import 'package:flutter/material.dart';

/// Quick meet-up suggestions offered on the social notes step. Picking one
/// pre-fills the notes field with its [description].
///
/// Mirrors the `MeetUpSuggestion` enum used by the family module's
/// `PlanMeetUpScreen` — kept as a local copy because `flow_engine` does not
/// depend on `family_relationships`. Each entry carries its own accent [color]
/// so the chips render in the designer's per-category colours.
enum MeetUpSuggestion {
  coffeeShop('Coffee Shop', 'coffee_shop', Icons.local_cafe_outlined,
      'Meeting at a coffee shop', Color(0xFF6E6E73)),
  restaurant('Restaurant', 'restaurant', Icons.restaurant_outlined,
      'Dine at a restaurant', Color(0xFF5B5BD6)),
  videoCall('Video Call', 'video_call', Icons.videocam_outlined,
      'Catch up over a video call', Color(0xFF2F6BFF)),
  park('Park', 'park', Icons.park_outlined, 'Meet up at the park',
      Color(0xFF1F9D55)),
  game('Game', 'game', Icons.sports_esports_outlined, 'Play a game together',
      Color(0xFF1C1C1E)),
  travel('Travel', 'travel', Icons.flight_outlined, 'Plan a trip together',
      Color(0xFF1C1C1E));

  const MeetUpSuggestion(
    this.label,
    this.apiValue,
    this.icon,
    this.description,
    this.color,
  );

  final String label;
  final String apiValue;
  final IconData icon;
  final String description;

  /// Accent colour for the icon + label in the suggestion grid.
  final Color color;
}
