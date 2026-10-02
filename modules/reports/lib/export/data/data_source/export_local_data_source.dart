import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Файловая сторона экспорта: временный файл, системный «Сохранить как» и
/// share sheet.
///
/// Оба системных диалога работают с готовым файлом на диске, поэтому PDF
/// сначала всегда пишется во временную папку.
class ExportLocalDataSource {
  const ExportLocalDataSource();

  static const String _pdfMimeType = 'application/pdf';

  /// Своя подпапка в temp: её целиком можно чистить, не задевая чужие файлы.
  static const String _exportDirName = 'reports_export';

  /// Перед записью папка очищается: PDF живёт только до следующего экспорта,
  /// иначе временная папка копила бы отчёт на каждое нажатие.
  Future<File> writeTemp(String fileName, Uint8List bytes) async {
    final Directory tempDir = await getTemporaryDirectory();
    final Directory exportDir = Directory('${tempDir.path}/$_exportDirName');

    if (await exportDir.exists()) {
      await exportDir.delete(recursive: true);
    }
    await exportDir.create(recursive: true);

    return File('${exportDir.path}/$fileName').writeAsBytes(bytes, flush: true);
  }

  /// `false` — человек закрыл диалог, ничего не сохранив.
  ///
  /// Через системный диалог, а не прямой записью в Downloads: так не нужны
  /// разрешения на хранилище (Android 9 и ниже) и одинаково работает iOS, где
  /// общей папки загрузок у приложения нет.
  Future<bool> saveToDevice(File file) async {
    final String? savedPath = await FlutterFileDialog.saveFile(
      params: SaveFileDialogParams(
        sourceFilePath: file.path,
        mimeTypesFilter: const [_pdfMimeType],
      ),
    );

    return savedPath != null;
  }

  /// `false` — share sheet закрыли без выбора получателя.
  ///
  /// Android не всегда сообщает, чем всё кончилось (`unavailable`), поэтому
  /// отменой считаем только явный `dismissed`.
  Future<bool> share(
    File file, {
    String? subject,
    Rect? origin,
  }) async {
    final ShareResult result = await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: _pdfMimeType)],
        subject: subject,
        sharePositionOrigin: origin,
      ),
    );

    return result.status != ShareResultStatus.dismissed;
  }
}
