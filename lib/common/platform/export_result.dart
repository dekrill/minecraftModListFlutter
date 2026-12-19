/// Чем закончился экспорт файла.
sealed class ExportResult {
  const ExportResult();
}

/// Файл записан на диск по пути [path].
final class SavedTo extends ExportResult {
  const SavedTo(this.path);

  final String path;
}

/// Файл отдан браузеру на скачивание.
final class Downloaded extends ExportResult {
  const Downloaded();
}

/// На этой платформе записать файл нечем.
final class NotSupported extends ExportResult {
  const NotSupported();
}

/// Записать пытались, но не вышло.
final class ExportFailed extends ExportResult {
  const ExportFailed(this.reason);

  final String reason;
}
