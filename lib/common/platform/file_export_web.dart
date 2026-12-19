import 'dart:js_interop';

import 'package:minecraft_mod_list/common/platform/export_result.dart';
import 'package:web/web.dart' as web;

/// Браузер: файл собирается в памяти и отдаётся на скачивание.
Future<ExportResult> exportTextFile(
  String fileName,
  String content, {
  String mimeType = 'text/plain;charset=utf-8',
}) async {
  final blob = web.Blob(
    [content.toJS].toJS,
    web.BlobPropertyBag(type: mimeType),
  );
  final url = web.URL.createObjectURL(blob);
  web.HTMLAnchorElement()
    ..href = url
    ..download = fileName
    ..click();
  Future<void>.delayed(
    const Duration(seconds: 1),
    () => web.URL.revokeObjectURL(url),
  );
  return const Downloaded();
}
