import 'package:json_annotation/json_annotation.dart';

part 'mod_project_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
final class ModProjectDto {
  const ModProjectDto({
    required this.id,
    required this.slug,
    required this.title,
    required this.description,
    required this.body,
    required this.downloads,
    required this.followers,
    required this.gameVersions,
    required this.loaders,
    required this.team,
    required this.versions,
    this.iconUrl,
  });

  factory ModProjectDto.fromJson(Map<String, dynamic> json) =>
      _$ModProjectDtoFromJson(json);

  final String id;
  final String slug;
  final String title;
  final String description;
  final String body;
  final String? iconUrl;
  final int downloads;
  final int followers;
  final List<String> gameVersions;
  final List<String> loaders;
  final String team;
  final List<String> versions;
}
