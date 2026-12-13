import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_page_dto.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';
import 'package:minecraft_mod_list/features/mod/domain/mods_page.dart';

extension ModModelStoredMapper on ModModel {
  StoredModDto toStored() => StoredModDto(
    id: id,
    slug: slug,
    title: title,
    description: description,
    body: body,
    author: author,
    iconUrl: iconUrl,
    downloads: downloads,
    follows: follows,
    loaders: loaders,
    gameVersions: gameVersions,
    dependencies: [
      for (final item in dependencies)
        StoredModDependencyDto(id: item.id, name: item.name),
    ],
  );
}

extension StoredModDtoMapper on StoredModDto {
  ModModel toModel() => ModModel(
    id: id,
    slug: slug,
    title: title,
    description: description,
    body: body,
    author: author,
    iconUrl: iconUrl,
    downloads: downloads,
    follows: follows,
    loaders: loaders,
    gameVersions: gameVersions,
    dependencies: [
      for (final item in dependencies)
        ModDependencyModel(id: item.id, name: item.name),
    ],
  );
}

extension StoredModPageDtoMapper on StoredModPageDto {
  ModsPage toPage({required bool fromCache}) => ModsPage(
    items: [for (final item in items) item.toModel()],
    hasMore: hasMore,
    fromCache: fromCache,
  );
}
