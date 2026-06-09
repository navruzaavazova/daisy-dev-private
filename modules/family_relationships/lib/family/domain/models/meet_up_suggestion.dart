import 'package:flutter/material.dart';

/// Quick-suggestion chips shown on the Plan Meet-up screen. Each carries its
/// own label + glyph; [apiValue] is the token sent to the backend later.
///
/// Picking a suggestion is optional — it just pre-fills the meet-up
/// description with [description] (the API has no dedicated field for it).
enum MeetUpSuggestion {
  // TODO(l10n): move labels/descriptions into the family locale.
  coffeeShop('Coffee Shop', 'coffee_shop', Icons.local_cafe_outlined,
      'Meeting at a coffee shop'),
  restaurant('Restaurant', 'restaurant', Icons.restaurant_outlined,
      'Dine at a restaurant'),
  videoCall('Video Call', 'video_call', Icons.videocam_outlined,
      'Catch up over a video call'),
  park('Park', 'park', Icons.park_outlined, 'Meet up at the park'),
  game('Game', 'game', Icons.sports_esports_outlined,
      'Play a game together'),
  movie('Movie', 'movie', Icons.movie_outlined, 'Watch a movie together'),
  walk('Walk', 'walk', Icons.directions_walk_outlined, 'Go for a walk'),
  travel('Travel', 'travel', Icons.flight_outlined, 'Plan a trip together');

  const MeetUpSuggestion(
    this.label,
    this.apiValue,
    this.icon,
    this.description,
  );

  final String label;
  final String apiValue;
  final IconData icon;

  /// Natural-language description used to pre-fill the notes/description field.
  final String description;
}
