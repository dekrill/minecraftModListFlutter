import 'package:minecraft_mod_list/features/mod/data/mock_mods.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_mod_repository.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Реализация репозитория модов на моковых данных.
///
/// В ЛР3 вместо моков будет сетевой источник данных, при этом
/// интерфейс [IModRepository] и доменная модель останутся неизменными.
final class ModRepository implements IModRepository {
  const ModRepository();

  @override
  Future<List<ModModel>> getMods({String? query}) async {
    // В ЛР3 запрос пойдет на сервер Modrinth с параметром запроса query
    final trimmed = query?.trim().toLowerCase() ?? '';
    if (trimmed.isEmpty) {
      return Future.value(mockMods);
    }

    final filtered = mockMods.where((mod) {
      final titleMatches = mod.title.toLowerCase().contains(trimmed);
      final descMatches = mod.description.toLowerCase().contains(trimmed);
      final authorMatches = mod.author.toLowerCase().contains(trimmed);
      return titleMatches || descMatches || authorMatches;
    }).toList();

    return Future.value(filtered);
  }

  @override
  Future<ModModel?> getModById(String id) async {
    for (final mod in mockMods) {
      if (mod.id == id) {
        return Future.value(mod);
      }
    }
    return Future.value(null);
  }
}
