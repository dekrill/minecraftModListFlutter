import 'package:json_annotation/json_annotation.dart';

part 'mod_hit_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
final class ModHitDto {
  const ModHitDto({
    required this.projectId,
    required this.slug,
    required this.title,
    required this.description,
    required this.author,
    required this.downloads,
    required this.follows,
    required this.categories,
    required this.versions,
    this.iconUrl,
  });

  factory ModHitDto.fromJson(Map<String, dynamic> json) =>
      _$ModHitDtoFromJson(json);

  final String projectId;
  final String slug;
  final String title;
  final String description;
  final String author;
  final String? iconUrl;
  final int downloads;
  final int follows;
  final List<String> categories;
  final List<String> versions;
}
