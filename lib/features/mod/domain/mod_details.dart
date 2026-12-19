import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Деталь мода и признак того, что она прочитана из сохранённых данных.
final class ModDetails {
  const ModDetails({required this.mod, this.fromCache = false});

  final ModModel mod;
  final bool fromCache;
}
