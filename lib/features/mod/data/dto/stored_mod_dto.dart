import 'package:json_annotation/json_annotation.dart';

part 'stored_mod_dto.g.dart';

/// Запись каталога в том виде, в каком она лежит в локальном хранилище.
@JsonSerializable(explicitToJson: true)
final class StoredModDto {
  const StoredModDto({
    required this.id,
    required this.slug,
    required this.title,
    required this.description,
    required this.body,
    required this.author,
    required this.iconUrl,
    required this.downloads,
    required this.follows,
    required this.loaders,
    required this.gameVersions,
    required this.dependencies,
  });

  factory StoredModDto.fromJson(Map<String, dynamic> json) =>
      _$StoredModDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredModDtoToJson(this);

  final String id;
  final String slug;
  final String title;
  final String description;
  final String body;
  final String author;
  final String iconUrl;
  final int downloads;
  final int follows;
  final List<String> loaders;
  final List<String> gameVersions;
  final List<StoredModDependencyDto> dependencies;
}

@JsonSerializable()
final class StoredModDependencyDto {
  const StoredModDependencyDto({required this.id, required this.name});

  factory StoredModDependencyDto.fromJson(Map<String, dynamic> json) =>
      _$StoredModDependencyDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredModDependencyDtoToJson(this);

  final String id;
  final String name;
}
