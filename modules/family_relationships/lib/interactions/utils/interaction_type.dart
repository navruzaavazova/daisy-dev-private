enum InteractionType {
  call,
  meeting,
  message,
  email;

  static InteractionType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'call':
        return InteractionType.call;
      case 'meeting':
        return InteractionType.meeting;
      case 'message':
        return InteractionType.message;
      case 'email':
      default:
        return InteractionType.email;
    }
  }

   String get interactionString => name;
}
