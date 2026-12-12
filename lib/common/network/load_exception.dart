/// Ошибка загрузки данных, которую понимают все слои выше источника данных.
sealed class LoadException implements Exception {
  const LoadException();
}

/// Нет соединения с сервером.
final class LoadNetworkException extends LoadException {
  const LoadNetworkException();
}

/// Сервер не ответил за отведённое время.
final class LoadTimeoutException extends LoadException {
  const LoadTimeoutException();
}

/// Запрошенная запись не найдена.
final class LoadNotFoundException extends LoadException {
  const LoadNotFoundException();
}

/// Сервер ограничил частоту запросов.
final class LoadRateLimitException extends LoadException {
  const LoadRateLimitException();
}

/// Сервер вернул ошибку 5xx.
final class LoadServerException extends LoadException {
  const LoadServerException(this.statusCode);

  final int statusCode;
}

/// Ответ пришёл в неожиданном виде.
final class LoadBadResponseException extends LoadException {
  const LoadBadResponseException([this.statusCode]);

  final int? statusCode;
}
