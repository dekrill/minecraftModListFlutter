import 'dart:convert';

import 'package:minecraft_mod_list/common/platform/file_export.dart';
import 'package:minecraft_mod_list/features/mod/data/data_sources/i_local_mod_data_source.dart';
import 'package:minecraft_mod_list/features/mod/data/mappers/stored_mod_mapper.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_favorites_repository.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Избранное в локальном хранилище.
final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalModDataSource _local;

  @override
  Future<List<ModModel>> getAll() async => [
    for (final item in await _local.getFavorites()) item.toModel(),
  ];

  @override
  Future<void> saveAll(List<ModModel> items) async {
    final stored = [for (final item in items) item.toStored()];
    await _local.saveFavorites(stored);
    for (final item in stored) {
      await _local.saveMod(item);
    }
  }

  @override
  Future<ExportResult> export(List<ModModel> items) {
    final content = const JsonEncoder.withIndent('  ')
        .convert([for (final item in items) item.toStored().toJson()]);
    return exportTextFile(
      'minecraft_mods_favorites.json',
      content,
      mimeType: 'application/json;charset=utf-8',
    );
  }
}
