class TimesModel {
  const TimesModel({
    required this.activeTimeMinutes,
    required this.leisureTimeMinutes,
    this.activeTimeHours,
    this.leisureTimeHours,
  });
  final int? activeTimeHours;
  final int activeTimeMinutes;
  final int? leisureTimeHours;
  final int leisureTimeMinutes;
}
