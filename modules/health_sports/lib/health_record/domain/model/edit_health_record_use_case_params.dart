class EditHealthRecordUseCaseParams {
  const EditHealthRecordUseCaseParams({
    required this.id,
    this.activity,
    this.source,
    this.value,
    this.unit,
  });
  final int id;
  final int? activity;
  final String? source;
  final double? value;
  final String? unit;
}
