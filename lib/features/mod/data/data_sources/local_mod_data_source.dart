import 'dart:convert';

import 'package:minecraft_mod_list/features/mod/data/data_sources/i_local_mod_data_source.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_page_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Локальные данные в shared_preferences.
final class LocalModDataSource implements ILocalModDataSource {
  LocalModDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const String _favoritesKey = 'favorites';

  static String _pageKey(String query, int offset, int limit) {
    final scope = query.isEmpty ? 'all' : Uri.encodeComponent(query);
    return 'mods_page:$scope:$offset:$limit';
  }

  static String _modKey(String id) => 'mod:${Uri.encodeComponent(id)}';

  @override
  Future<StoredModPageDto?> getPage({
    required String query,
    required int offset,
    required int limit,
  }) async {
    final raw = await _prefs.getString(_pageKey(query, offset, limit));
    if (raw == null) return null;
    try {
      return StoredModPageDto.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      return null;
    }
  }

  @override
  Future<void> savePage({
    required String query,
    required int offset,
    required int limit,
    required StoredModPageDto page,
  }) => _prefs.setString(
    _pageKey(query, offset, limit),
    jsonEncode(page.toJson()),
  );

  @override
  Future<StoredModDto?> getMod(String id) async {
    final raw = await _prefs.getString(_modKey(id));
    if (raw == null) return null;
    try {
      return StoredModDto.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      return null;
    }
  }

  @override
  Future<void> saveMod(StoredModDto mod) =>
      _prefs.setString(_modKey(mod.id), jsonEncode(mod.toJson()));

  @override
  Future<List<StoredModDto>> getFavorites() async =>
      await _readList(_favoritesKey) ?? [];

  @override
  Future<void> saveFavorites(List<StoredModDto> items) =>
      _writeList(_favoritesKey, items);

  Future<List<StoredModDto>?> _readList(String key) async {
    final raw = await _prefs.getString(key);
    if (raw == null) return null;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return [
        for (final item in list)
          StoredModDto.fromJson(item as Map<String, dynamic>),
      ];
    } on Object {
      return null;
    }
  }

  Future<void> _writeList(String key, List<StoredModDto> items) => _prefs
      .setString(key, jsonEncode([for (final item in items) item.toJson()]));
}
