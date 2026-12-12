import 'package:minecraft_mod_list/features/mod/data/dto/mod_detail_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_hit_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_project_dto.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

const Set<String> _loaderCategories = {
  'fabric',
  'forge',
  'neoforge',
  'quilt',
  'liteloader',
  'modloader',
  'rift',
  'bukkit',
  'spigot',
  'paper',
  'purpur',
  'folia',
  'velocity',
  'bungeecord',
};

extension ModHitDtoMapper on ModHitDto {
  ModModel toModel() {
    return ModModel(
      id: projectId,
      slug: slug,
      title: title,
      description: description,
      body: '',
      author: author,
      iconUrl: iconUrl ?? '',
      downloads: downloads,
      follows: follows,
      loaders: categories
          .where(_loaderCategories.contains)
          .toList(growable: false),
      gameVersions: versions,
    );
  }
}

extension ModProjectDtoMapper on ModProjectDto {
  ModModel toModel({
    required String author,
    required List<ModDependencyModel> dependencies,
  }) {
    return ModModel(
      id: id,
      slug: slug,
      title: title,
      description: description,
      body: body,
      author: author,
      iconUrl: iconUrl ?? '',
      downloads: downloads,
      follows: followers,
      loaders: loaders,
      gameVersions: gameVersions,
      dependencies: dependencies,
    );
  }

  ModDependencyModel toDependencyModel() {
    return ModDependencyModel(id: id, name: title);
  }
}

extension ModDetailDtoMapper on ModDetailDto {
  ModModel toModel() {
    return project.toModel(
      author: author,
      dependencies: dependencies
          .map((item) => item.toDependencyModel())
          .toList(growable: false),
    );
  }
}
