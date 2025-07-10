import 'dart:ui';

import 'package:share_plus/share_plus.dart';

abstract class ShareService {
  Future<ShareResult> share(String text, {String? subject});
  Future<ShareResult> shareFiles(
    List<XFile>? files, {
    String? subject,
    String? text,
    Rect? sharePositionOrigin,
  });
}

class PlusShareServiceImpl implements ShareService {
  const PlusShareServiceImpl();

  @override
  Future<ShareResult> share(String text, {String? subject}) {
    return SharePlus.instance.share(
      ShareParams(
        text: text,
        subject: subject,
      ),
    );
  }

  @override
  Future<ShareResult> shareFiles(
    List<XFile>? files, {
    String? subject,
    String? text,
    Rect? sharePositionOrigin,
  }) {
    return SharePlus.instance.share(
      ShareParams(
        files: files,
        subject: subject,
        text: text,
        sharePositionOrigin: sharePositionOrigin,
      ),
    );
  }
}
