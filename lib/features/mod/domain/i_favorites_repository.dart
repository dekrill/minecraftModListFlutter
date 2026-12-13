import 'package:minecraft_mod_list/common/platform/export_result.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Избранное хранится на устройстве и открывается без сети.
abstract interface class IFavoritesRepository {
  Future<List<ModModel>> getAll();

  Future<void> saveAll(List<ModModel> items);

  Future<ExportResult> export(List<ModModel> items);
}
