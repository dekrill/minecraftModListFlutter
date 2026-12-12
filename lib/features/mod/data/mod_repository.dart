import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/features/mod/data/data_sources/i_mod_data_source.dart';
import 'package:minecraft_mod_list/features/mod/data/mappers/mod_mapper.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_mod_repository.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';
import 'package:minecraft_mod_list/features/mod/domain/mods_page.dart';

/// Репозиторий каталога модов: переводит ответы источника в доменные модели.
final class ModRepository implements IModRepository {
  const ModRepository(this._dataSource);

  final IModDataSource _dataSource;

  @override
  Future<ModsPage> getMods({
    String query = '',
    int offset = 0,
    int limit = 20,
  }) async {
    final response = await _dataSource.searchMods(
      query: query,
      offset: offset,
      limit: limit,
    );
    final items = response.hits
        .map((hit) => hit.toModel())
        .toList(growable: false);

    return ModsPage(
      items: items,
      hasMore: response.offset + items.length < response.totalHits,
    );
  }

  @override
  Future<ModModel?> getModById(String id) async {
    try {
      final detail = await _dataSource.getModDetail(id);
      return detail.toModel();
    } on LoadNotFoundException {
      return null;
    }
  }
}
