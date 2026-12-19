import 'dart:io';

import 'package:flutter/services.dart';
import 'package:minecraft_mod_list/common/platform/export_result.dart';
import 'package:path_provider/path_provider.dart';

/// Android, iOS, desktop: файл ложится в папку загрузок или в документы.
Future<ExportResult> exportTextFile(
  String fileName,
  String content, {
  String mimeType = 'text/plain;charset=utf-8',
}) async {
  final Directory directory;
  try {
    directory =
        await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
  } on MissingPluginException {
    return const NotSupported();
  } on UnsupportedError {
    return const NotSupported();
  }

  try {
    final file = File('${directory.path}${Platform.pathSeparator}$fileName');
    await file.writeAsString(content);
    return SavedTo(file.path);
  } on FileSystemException catch (error) {
    return ExportFailed(error.message);
  }
}
