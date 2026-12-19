import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/features/mod/data/data_sources/i_local_mod_data_source.dart';
import 'package:minecraft_mod_list/features/mod/data/data_sources/i_mod_data_source.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_page_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/mappers/mod_mapper.dart';
import 'package:minecraft_mod_list/features/mod/data/mappers/stored_mod_mapper.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_mod_repository.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_details.dart';
import 'package:minecraft_mod_list/features/mod/domain/mods_page.dart';

/// Репозиторий каталога модов на сетевом и локальном источниках.
final class ModRepository implements IModRepository {
  const ModRepository(this._network, this._local);

  final IModDataSource _network;
  final ILocalModDataSource _local;

  @override
  Future<ModsPage> getMods({
    String query = '',
    int offset = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _network.searchMods(
        query: query,
        offset: offset,
        limit: limit,
      );
      final items = response.hits
          .map((hit) => hit.toModel())
          .toList(growable: false);
      final hasMore = response.offset + items.length < response.totalHits;

      await _local.savePage(
        query: query,
        offset: offset,
        limit: limit,
        page: StoredModPageDto(
          items: [for (final item in items) item.toStored()],
          hasMore: hasMore,
        ),
      );

      return ModsPage(items: items, hasMore: hasMore);
    } on LoadException catch (error) {
      if (error is! LoadNetworkException && error is! LoadTimeoutException) {
        rethrow;
      }
      final cached = await _local.getPage(
        query: query,
        offset: offset,
        limit: limit,
      );
      if (cached == null) rethrow;
      return cached.toPage(fromCache: true);
    }
  }

  @override
  Future<ModDetails?> getModById(String id) async {
    try {
      final detail = await _network.getModDetail(id);
      final mod = detail.toModel();
      await _local.saveMod(mod.toStored());
      return ModDetails(mod: mod);
    } on LoadNotFoundException {
      return null;
    } on LoadException catch (error) {
      if (error is! LoadNetworkException && error is! LoadTimeoutException) {
        rethrow;
      }
      final cached = await _local.getMod(id);
      if (cached == null) rethrow;
      return ModDetails(mod: cached.toModel(), fromCache: true);
    }
  }
}
