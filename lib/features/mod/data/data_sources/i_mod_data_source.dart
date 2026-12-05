import 'package:minecraft_mod_list/features/mod/data/dto/mod_detail_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_search_response_dto.dart';

/// Источник данных каталога модов.
abstract interface class IModDataSource {
  Future<ModSearchResponseDto> searchMods({
    required String query,
    required int offset,
    required int limit,
  });

  Future<ModDetailDto> getModDetail(String id);
}
