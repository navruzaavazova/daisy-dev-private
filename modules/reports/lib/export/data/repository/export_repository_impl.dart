import 'dart:io';

import 'package:network/network.dart';
import 'package:reports/reports.dart';

class ExportRepositoryImpl implements ExportRepository {
  const ExportRepositoryImpl({
    required ReportPdfBuilder pdfBuilder,
    required ExportLocalDataSource localDataSource,
  })  : _pdfBuilder = pdfBuilder,
        _localDataSource = localDataSource;

  final ReportPdfBuilder _pdfBuilder;
  final ExportLocalDataSource _localDataSource;

  @override
  Future<ExportOutcome> exportReport(ExportReportParams params) async {
    // Всё, что вылетело не [Failure] (PlatformException из диалога, ошибка
    // записи файла, битый шрифт), заворачиваем в [UnhandledFailure]:
    // `UseCase.convertError` пропускает дальше только Failure, и без этого блок
    // не дошёл бы до состояния ошибки, а иконка так и крутилась бы.
    try {
      final File file = await _localDataSource.writeTemp(
        ReportPdfBuilder.fileName(params.report),
        await _pdfBuilder.build(params.report, params.locale),
      );

      return switch (params.action) {
        ExportAction.download => await _localDataSource.saveToDevice(file)
            ? ExportOutcome.saved
            : ExportOutcome.cancelled,
        ExportAction.share => await _localDataSource.share(
            file,
            subject: params.locale.reportPdfShareSubject,
            origin: params.shareOrigin,
          )
              ? ExportOutcome.shared
              : ExportOutcome.cancelled,
      };
    } on Failure {
      rethrow;
    } catch (error, stackTrace) {
      throw UnhandledFailure(error, stackTrace);
    }
  }
}
