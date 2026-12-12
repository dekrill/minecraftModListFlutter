import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';
import 'package:minecraft_mod_list/features/mod/domain/mods_page.dart';

/// Интерфейс репозитория модов.
abstract interface class IModRepository {
  Future<ModsPage> getMods({String query = '', int offset = 0, int limit = 20});

  Future<ModModel?> getModById(String id);
}
