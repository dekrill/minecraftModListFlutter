import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_page_dto.dart';

/// Что приложение хранит локально: страницы каталога, детали и избранное.
abstract interface class ILocalModDataSource {
  Future<StoredModPageDto?> getPage({
    required String query,
    required int offset,
    required int limit,
  });

  Future<void> savePage({
    required String query,
    required int offset,
    required int limit,
    required StoredModPageDto page,
  });

  Future<StoredModDto?> getMod(String id);

  Future<void> saveMod(StoredModDto mod);

  Future<List<StoredModDto>> getFavorites();

  Future<void> saveFavorites(List<StoredModDto> items);
}
