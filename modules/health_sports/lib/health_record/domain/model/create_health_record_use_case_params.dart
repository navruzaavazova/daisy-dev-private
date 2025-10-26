class CreateHealthRecordUseCaseParams {
  const CreateHealthRecordUseCaseParams({
    required this.activity,
    required this.source,
    required this.value,
    required this.unit,
  });
  final int activity;
  final String source;
  final double value;
  final String unit;
}