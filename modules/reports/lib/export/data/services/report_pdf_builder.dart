import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:reports/reports.dart';

/// Собирает PDF из того же [ReportsOverviewModel], что рисует экран Reports.
///
/// Только цифры и списки, без графиков: документ нужен, чтобы его прочитали и
/// переслали, а не чтобы он повторял вёрстку экрана. Числа форматируются теми
/// же [OverviewFormatters], поэтому в файле и на экране они совпадают.
class ReportPdfBuilder {
  const ReportPdfBuilder();

  // Geist — единственный TTF в common_base с кириллицей. Встроенная в `pdf`
  // Helvetica знает только Latin-1, и кириллические имена кругов и целей
  // превратились бы в пустые прямоугольники. SF Pro не подходит: это CFF
  // (.otf), а `pdf` читает только TrueType.
  static const String _regularFontAsset = 'packages/common_base/fonts/geist/Geist-Regular.ttf';
  static const String _boldFontAsset = 'packages/common_base/fonts/geist/Geist-SemiBold.ttf';

  // Значения из DaisyThemeColors (brand900, textSub600, gray100): темы в PDF
  // нет, а импорт common_base сюда приносит конфликт имён `L10n`.
  static const PdfColor _accent = PdfColor.fromInt(0xff14532D);
  static const PdfColor _muted = PdfColor.fromInt(0xff525866);
  static const PdfColor _divider = PdfColor.fromInt(0xffEDEDED);

  /// Чем заполняем ячейку, когда значения нет. Не [OverviewFormatters]
  /// `placeholder`: «0» в колонке даты читается как баг.
  static const String _missing = '—';

  static final DateFormat _dateFormat = DateFormat('d MMM yyyy');

  /// Шрифты читаются из ассетов один раз за процесс: повторять это на каждый
  /// экспорт незачем.
  static pw.ThemeData? _theme;

  Future<Uint8List> build(ReportsOverviewModel report, L10n locale) async {
    final pw.ThemeData theme = _theme ??= await _loadTheme();

    final document = pw.Document(
      theme: theme,
      title: locale.reportPdfTitle,
      creator: 'Daisy',
    );

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        footer: _pageNumber,
        // Плоский список, а не колонка на секцию: MultiPage переносит на новую
        // страницу только детей верхнего уровня, поэтому таблицы целей и
        // кругов идут отдельными детьми — длинные они иначе бы не влезли.
        build: (_) => [
          ..._header(report, locale),
          ..._work(report.work, locale),
          ..._health(report.health, locale),
          ..._relaxation(report.relaxation, locale),
          ..._family(report.family, locale),
          ..._finance(report.finance, locale),
        ],
      ),
    );

    return document.save();
  }

  /// Имя файла без пути: `daisy-report-weekly-2026-10-02.pdf`.
  static String fileName(ReportsOverviewModel report) {
    final String date = DateFormat('yyyy-MM-dd').format(DateTime.now());

    return 'daisy-report-${report.period.name}-$date.pdf';
  }

  static Future<pw.ThemeData> _loadTheme() async {
    final ByteData regular = await rootBundle.load(_regularFontAsset);
    final ByteData bold = await rootBundle.load(_boldFontAsset);

    return pw.ThemeData.withFont(
      base: pw.Font.ttf(regular),
      bold: pw.Font.ttf(bold),
    );
  }

  List<pw.Widget> _header(ReportsOverviewModel report, L10n locale) {
    return [
      pw.Text(
        locale.reportPdfTitle,
        style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, color: _accent),
      ),
      pw.SizedBox(height: 6),
      pw.Text(
        _periodLine(report, locale),
        style: const pw.TextStyle(fontSize: 12),
      ),
      pw.SizedBox(height: 2),
      pw.Text(
        locale.reportPdfGeneratedOn(_dateFormat.format(DateTime.now())),
        style: const pw.TextStyle(fontSize: 10, color: _muted),
      ),
      pw.SizedBox(height: 8),
      pw.Divider(color: _divider),
    ];
  }

  List<pw.Widget> _work(WorkReportModel work, L10n locale) {
    return [
      _section(locale.work, [
        (locale.completionPercent, _percent(work.completionPercentage)),
        (locale.planned, OverviewFormatters.number(work.plannedCount)),
        (locale.completed, OverviewFormatters.number(work.completedCount)),
      ]),
    ];
  }

  List<pw.Widget> _health(HealthReportModel health, L10n locale) {
    return [
      _section(locale.health, [
        (locale.overallHealth, _percent(health.overallHealthPercentage)),
        (locale.steps, OverviewFormatters.number(health.steps)),
        (locale.caloriesTodayLabel, '${OverviewFormatters.number(health.caloriesToday)} ${locale.kcal}'),
      ]),
    ];
  }

  List<pw.Widget> _relaxation(RelaxationReportModel relaxation, L10n locale) {
    final double? change = relaxation.savedHoursChangePercentage;
    final String savedTime = '${OverviewFormatters.signed(relaxation.savedHours)} ${locale.hours}';

    return [
      _section(locale.relaxation, [
        (locale.relaxed, _percent(relaxation.relaxationPercentage)),
        (locale.productiveTimeOfDay, _duration(relaxation.productiveTimeMinutes, locale)),
        (locale.leisureTimeOfDay, _duration(relaxation.leisureTimeMinutes, locale)),
        (
          locale.timeSaved,
          change == null ? savedTime : '$savedTime (${OverviewFormatters.signed(change)}%)',
        ),
        (locale.activeHours, '${OverviewFormatters.compactNumber(relaxation.activeHours)} ${locale.unitHour}'),
        (
          locale.dailyActivities,
          '${OverviewFormatters.compactNumber(relaxation.dailyActivitiesMinutes)} ${locale.unitMins}',
        ),
        (locale.hobbies, '${OverviewFormatters.compactNumber(relaxation.hobbiesMinutes)} ${locale.unitMins}'),
      ]),
    ];
  }

  List<pw.Widget> _family(FamilyRelationshipsModel family, L10n locale) {
    final double? overall = family.overallPercentage;
    final RecentInteractionModel? interaction = family.recentInteraction;

    return [
      _section(locale.family, [
        // Бэкенд считает общий процент только для weekly — на остальных
        // периодах строку не показываем вовсе, а не рисуем «0%».
        if (overall != null) (locale.overall, _percent(overall)),
        (
          locale.recentInteraction,
          interaction == null
              ? _missing
              : '${interaction.personDisplayName ?? interaction.interactionTypeDisplay} · '
                  '${OverviewFormatters.relativeTime(interaction.occurredAt, locale)}',
        ),
      ]),
      if (family.groups.isEmpty)
        _emptyNote(locale.noGroupsYet)
      else
        _list(
          headers: [locale.group, locale.interaction, locale.lastContact],
          rows: [
            for (final group in family.groups)
              [
                group.name,
                _percent(group.interactionScore),
                _date(group.lastContactedAt),
              ],
          ],
        ),
    ];
  }

  List<pw.Widget> _finance(FinanceReportModel finance, L10n locale) {
    return [
      _section(locale.finance, [
        (locale.progress, _percent(finance.overallProgressPercentage)),
        (locale.savedAmount, OverviewFormatters.money(finance.totalCurrentAmount)),
        (locale.targetAmount, OverviewFormatters.money(finance.totalTargetAmount)),
      ]),
      if (finance.goals.isEmpty)
        _emptyNote(locale.noGoalsYet)
      else
        _list(
          headers: [locale.goals, locale.savedAmount, locale.targetAmount, locale.progress, locale.dueDate],
          rows: [
            for (final goal in finance.goals)
              [
                goal.title,
                OverviewFormatters.money(goal.currentAmount),
                OverviewFormatters.money(goal.targetAmount),
                _percent(goal.progressPercentage),
                _date(goal.targetDate),
              ],
          ],
        ),
    ];
  }

  /// Заголовок вместе с цифрами секции — одним неразрывным блоком: иначе
  /// заголовок мог остаться внизу страницы, а цифры уехать на следующую.
  pw.Widget _section(String title, List<(String, String)> stats) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 20, bottom: 6),
          child: pw.Text(
            title,
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: _accent),
          ),
        ),
        _stats(stats),
      ],
    );
  }

  /// Пары «подпись — значение» без шапки.
  pw.Widget _stats(List<(String, String)> rows) {
    return pw.TableHelper.fromTextArray(
      data: [
        for (final (label, value) in rows) [label, value],
      ],
      headerCount: 0,
      border: const pw.TableBorder(
        horizontalInside: pw.BorderSide(color: _divider, width: 0.5),
      ),
      columnWidths: const {
        0: pw.FlexColumnWidth(3),
        1: pw.FlexColumnWidth(2),
      },
      cellAlignments: const {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.centerRight,
      },
      cellPadding: const pw.EdgeInsets.symmetric(vertical: 5),
      textStyleBuilder: (index, _, __) => index == 0
          ? const pw.TextStyle(fontSize: 11, color: _muted)
          : pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
    );
  }

  /// Таблица с шапкой; первая колонка — название, остальные — цифры.
  pw.Widget _list({
    required List<String> headers,
    required List<List<String>> rows,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 10),
      child: pw.TableHelper.fromTextArray(
        headers: headers,
        data: rows,
        border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: _divider, width: 0.5),
        ),
        headerDecoration: const pw.BoxDecoration(color: _divider),
        headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
        cellStyle: const pw.TextStyle(fontSize: 10),
        headerAlignment: pw.Alignment.centerLeft,
        cellAlignment: pw.Alignment.centerLeft,
        columnWidths: {
          0: const pw.FlexColumnWidth(3),
          for (var i = 1; i < headers.length; i++) i: const pw.FlexColumnWidth(2),
        },
      ),
    );
  }

  pw.Widget _emptyNote(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 8),
      child: pw.Text(text, style: const pw.TextStyle(fontSize: 10, color: _muted)),
    );
  }

  pw.Widget _pageNumber(pw.Context context) {
    return pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Text(
        '${context.pageNumber} / ${context.pagesCount}',
        style: const pw.TextStyle(fontSize: 9, color: _muted),
      ),
    );
  }

  String _periodLine(ReportsOverviewModel report, L10n locale) {
    final String period = switch (report.period) {
      ReportPeriod.overall => locale.overall,
      ReportPeriod.weekly => locale.weekly,
      ReportPeriod.monthly => locale.monthly,
    };

    final DateTime? start = report.startDate;
    final DateTime? end = report.endDate;
    if (start == null || end == null) return period;

    return '$period · ${_dateFormat.format(start)} – ${_dateFormat.format(end)}';
  }

  String _percent(num? value) => '${OverviewFormatters.number(value)}%';

  String _date(DateTime? value) => value == null ? _missing : _dateFormat.format(value);

  /// `94` → `1 hr 34 min` — та же разбивка, что в плитках на экране.
  String _duration(double? minutes, L10n locale) {
    return OverviewFormatters.durationsFromMinutes(minutes, locale)
        .map((part) => part.unit == null ? part.value : '${part.value} ${part.unit}')
        .join(' ');
  }
}
