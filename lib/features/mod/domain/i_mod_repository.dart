import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Интерфейс репозитория модов.
abstract interface class IModRepository {
  /// Получить список модов (с опциональной фильтрацией по поисковому запросу [query]).
  Future<List<ModModel>> getMods({String? query});

  /// Получить информацию о моде по его идентификатору [id].
  Future<ModModel?> getModById(String id);
}
