class GoalId {
  final int id;
  const GoalId({
    required this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
    };
  }
}
