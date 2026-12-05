import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/l10n/app_localizations.dart';

/// Подпись ошибки загрузки на языке интерфейса.
extension LoadExceptionMessage on LoadException {
  String message(AppLocalizations l10n) {
    return switch (this) {
      LoadNetworkException() => l10n.errorNetwork,
      LoadTimeoutException() => l10n.errorTimeout,
      LoadNotFoundException() => l10n.modNotFound,
      LoadRateLimitException() => l10n.errorRateLimited,
      LoadServerException() => l10n.errorServer,
      LoadBadResponseException() => l10n.errorBadResponse,
    };
  }
}
