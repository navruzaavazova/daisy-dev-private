class GoalId {
  const GoalId({
    required this.id,
  });
  final int id;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
    };
  }
}
