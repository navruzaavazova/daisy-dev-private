class EventId {
  final int id;
  const EventId({
    required this.id,
  });
  Map<String, dynamic> toMap() => {
        'id': id,
      };
}
