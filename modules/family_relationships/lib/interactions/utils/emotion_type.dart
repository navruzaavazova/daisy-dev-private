enum EmotionType {
  neutral,
  sad,
  happy,
  excited,
  angry;

  static EmotionType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'sad':
        return EmotionType.sad;
      case 'happy':
        return EmotionType.happy;
      case 'excited':
        return EmotionType.excited;
      case 'angry':
        return EmotionType.angry;
      case 'neutral':
      default:
        return EmotionType.neutral;
    }
  }

  String get nameString => name;
}
