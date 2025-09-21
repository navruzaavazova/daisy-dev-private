class EventId {
  const EventId({
    required this.id,
  });
  final int id;
  Map<String, dynamic> toMap() => {
        'id': id,
      };
}
