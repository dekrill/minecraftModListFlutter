import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Страница каталога: записи и признак того, что дальше есть ещё.
final class ModsPage {
  const ModsPage({
    required this.items,
    required this.hasMore,
    this.fromCache = false,
  });

  final List<ModModel> items;
  final bool hasMore;

  /// Страница прочитана из локального хранилища, потому что сети не было.
  final bool fromCache;
}
