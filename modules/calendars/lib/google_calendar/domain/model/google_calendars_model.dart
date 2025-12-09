
class GoogleCalendarsModel {
  const GoogleCalendarsModel({
    required this.kind,
    required this.etag,
    required this.id,
    required this.summary,
    this.timeZone,
    this.colorId,
    this.backgroundColor,
    this.foregroundColor,
    this.selected,
    this.accessRole,
    this.primary,
  });
  final String? kind;
  final String? etag;
  final String id;
  final String summary;
  final String? timeZone;
  final String? colorId;
  final String? backgroundColor;
  final String? foregroundColor;
  final bool? selected;
  final String? accessRole;
  final bool? primary;
}
