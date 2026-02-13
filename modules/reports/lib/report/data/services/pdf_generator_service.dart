import 'dart:io';
import 'package:common_base/common_base.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:reports/reports.dart';

abstract class PdfGeneratorService {
  Future<File> generateReportPdf(ReportModel report);
  Future<File> generateMultipleReportsPdf(
      List<ReportModel> reports, PeriodEnum period);
}

class PdfGeneratorServiceImpl implements PdfGeneratorService {
  @override
  Future<File> generateReportPdf(ReportModel report) async {
    final pdf = pw.Document();

    // Create PDF content
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Header
            pw.Header(
              level: 0,
              child: pw.Text(
                'Report: ${report.categoryName}',
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 20),

            // Period Information
            pw.Container(
              padding: const pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Period: ${report.period.name.toUpperCase()}',
                    style: pw.TextStyle(
                      fontSize: 16,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 8),
                  pw.Text(
                    'From: ${report.startDate}',
                    style: const pw.TextStyle(fontSize: 12),
                  ),
                  pw.Text(
                    'To: ${report.endDate}',
                    style: const pw.TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),

            // Overall Statistics
            pw.Text(
              'Overall Statistics',
              style: pw.TextStyle(
                fontSize: 18,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Container(
              padding: const pw.EdgeInsets.all(16),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  _buildStatRow(
                      'Completion', '${report.percentage.toStringAsFixed(1)}%'),
                  pw.SizedBox(height: 8),
                  _buildStatRow('Planned Hours',
                      '${report.plannedHours.toStringAsFixed(1)}h'),
                  pw.SizedBox(height: 8),
                  _buildStatRow('Actual Hours',
                      '${report.actualHours.toStringAsFixed(1)}h'),
                  pw.SizedBox(height: 8),
                  _buildStatRow(
                      'Difference', '${report.difference.toStringAsFixed(1)}h'),
                  pw.SizedBox(height: 8),
                  _buildStatRow('Balance Status', report.balanceStatus),
                ],
              ),
            ),
            pw.SizedBox(height: 20),

            // Subcategories
            if (report.subcategories.isNotEmpty) ...[
              pw.Text(
                'Subcategories',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Table(
                border: pw.TableBorder.all(color: PdfColors.grey400),
                children: [
                  // Header row
                  pw.TableRow(
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.grey300,
                    ),
                    children: [
                      _buildTableCell('Subcategory', isHeader: true),
                      _buildTableCell('Hours', isHeader: true),
                      _buildTableCell('Distribution', isHeader: true),
                    ],
                  ),
                  // Data rows
                  ...report.subcategories.map(
                    (sub) => pw.TableRow(
                      children: [
                        _buildTableCell(sub.subcategoryName),
                        _buildTableCell(
                            '${sub.actualHours.toStringAsFixed(1)}h'),
                        _buildTableCell(
                            '${sub.distributionPercentage.toStringAsFixed(1)}%'),
                      ],
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 20),
            ],

            // AI Insights
            if (report.aiInsights.isNotEmpty) ...[
              pw.Text(
                'AI Insights & Recommendations',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              ...report.aiInsights.map(
                (insight) => pw.Container(
                  margin: const pw.EdgeInsets.only(bottom: 16),
                  padding: const pw.EdgeInsets.all(16),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey400),
                    borderRadius:
                        const pw.BorderRadius.all(pw.Radius.circular(8)),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Highlight:',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        insight.highlight,
                        style: const pw.TextStyle(fontSize: 12),
                      ),
                      pw.SizedBox(height: 12),
                      pw.Text(
                        'Recommendation:',
                        style: pw.TextStyle(
                          fontSize: 14,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        insight.recommendation,
                        style: const pw.TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            // Footer
            pw.SizedBox(height: 20),
            pw.Divider(),
            pw.SizedBox(height: 10),
            pw.Text(
              'Generated on: ${DateTime.now().toString().split('.')[0]}',
              style: const pw.TextStyle(
                fontSize: 10,
                color: PdfColors.grey600,
              ),
            ),
          ];
        },
      ),
    );

    // Save PDF to file
    final output = await getTemporaryDirectory();
    final file = File(
      '${output.path}/report_${report.categorySlug}_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
    await file.writeAsBytes(await pdf.save());

    return file;
  }

  @override
  Future<File> generateMultipleReportsPdf(
      List<ReportModel> reports, PeriodEnum period) async {
    final pdf = pw.Document();

    // Get date range from first report (all should have same period)
    final dateRange = reports.isNotEmpty
        ? '${reports.first.startDate} - ${reports.first.endDate}'
        : '';

    // Create cover page
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Center(
            child: pw.Column(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Complete Report',
                  style: pw.TextStyle(
                    fontSize: 32,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 20),
                pw.Text(
                  'All Categories',
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.grey700,
                  ),
                ),
                pw.SizedBox(height: 40),
                pw.Container(
                  padding: const pw.EdgeInsets.all(20),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey400, width: 2),
                    borderRadius:
                        const pw.BorderRadius.all(pw.Radius.circular(12)),
                  ),
                  child: pw.Column(
                    children: [
                      pw.Text(
                        'Period: ${period.name.toUpperCase()}',
                        style: pw.TextStyle(
                          fontSize: 18,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 10),
                      pw.Text(
                        dateRange,
                        style: const pw.TextStyle(
                          fontSize: 14,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 40),
                pw.Text(
                  'Generated on: ${DateTime.now().toString().split('.')[0]}',
                  style: const pw.TextStyle(
                    fontSize: 12,
                    color: PdfColors.grey600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    // Add a page for each category
    for (final report in reports) {
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          build: (pw.Context context) {
            return [
              // Header
              pw.Header(
                level: 0,
                child: pw.Text(
                  report.categoryName,
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 20),

              // Overall Statistics
              pw.Text(
                'Overall Statistics',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                padding: const pw.EdgeInsets.all(16),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400),
                  borderRadius:
                      const pw.BorderRadius.all(pw.Radius.circular(8)),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    _buildStatRow('Completion',
                        '${report.percentage.toStringAsFixed(1)}%'),
                    pw.SizedBox(height: 8),
                    _buildStatRow('Planned Hours',
                        '${report.plannedHours.toStringAsFixed(1)}h'),
                    pw.SizedBox(height: 8),
                    _buildStatRow('Actual Hours',
                        '${report.actualHours.toStringAsFixed(1)}h'),
                    pw.SizedBox(height: 8),
                    _buildStatRow('Difference',
                        '${report.difference.toStringAsFixed(1)}h'),
                    pw.SizedBox(height: 8),
                    _buildStatRow('Balance Status', report.balanceStatus),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),

              // Subcategories
              if (report.subcategories.isNotEmpty) ...[
                pw.Text(
                  'Subcategories',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 10),
                pw.Table(
                  border: pw.TableBorder.all(color: PdfColors.grey400),
                  children: [
                    // Header row
                    pw.TableRow(
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.grey300,
                      ),
                      children: [
                        _buildTableCell('Subcategory', isHeader: true),
                        _buildTableCell('Hours', isHeader: true),
                        _buildTableCell('Distribution', isHeader: true),
                      ],
                    ),
                    // Data rows
                    ...report.subcategories.map(
                      (sub) => pw.TableRow(
                        children: [
                          _buildTableCell(sub.subcategoryName),
                          _buildTableCell(
                              '${sub.actualHours.toStringAsFixed(1)}h'),
                          _buildTableCell(
                              '${sub.distributionPercentage.toStringAsFixed(1)}%'),
                        ],
                      ),
                    ),
                  ],
                ),
                pw.SizedBox(height: 20),
              ],

              // AI Insights
              if (report.aiInsights.isNotEmpty) ...[
                pw.Text(
                  'AI Insights & Recommendations',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 10),
                ...report.aiInsights.map(
                  (insight) => pw.Container(
                    margin: const pw.EdgeInsets.only(bottom: 16),
                    padding: const pw.EdgeInsets.all(16),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey400),
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(8)),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Highlight:',
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          insight.highlight,
                          style: const pw.TextStyle(fontSize: 12),
                        ),
                        pw.SizedBox(height: 12),
                        pw.Text(
                          'Recommendation:',
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.Text(
                          insight.recommendation,
                          style: const pw.TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ];
          },
        ),
      );
    }

    // Save PDF to file
    final output = await getTemporaryDirectory();
    final file = File(
      '${output.path}/report_all_categories_${period.name}_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
    await file.writeAsBytes(await pdf.save());

    return file;
  }

  pw.Widget _buildStatRow(String label, String value) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(
          label,
          style: const pw.TextStyle(fontSize: 12),
        ),
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 12,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
      ],
    );
  }

  pw.Widget _buildTableCell(String text, {bool isHeader = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 12,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }
}
