import 'package:flutter/material.dart';

/// Quick-suggestion chips shown on the Plan Meet-up screen. Each carries its
/// own label + glyph; [apiValue] is the token sent to the backend later.
enum MeetUpSuggestion {
  coffeeShop('Coffee Shop', 'coffee_shop', Icons.local_cafe_outlined),
  restaurant('Restaurant', 'restaurant', Icons.restaurant_outlined),
  videoCall('Video Call', 'video_call', Icons.videocam_outlined),
  park('Park', 'park', Icons.park_outlined),
  game('Game', 'game', Icons.sports_esports_outlined),
  travel('Travel', 'travel', Icons.flight_outlined);

  const MeetUpSuggestion(this.label, this.apiValue, this.icon);

  final String label;
  final String apiValue;
  final IconData icon;
}
