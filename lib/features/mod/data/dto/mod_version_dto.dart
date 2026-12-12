import 'package:json_annotation/json_annotation.dart';

part 'mod_version_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
final class ModVersionDto {
  const ModVersionDto({required this.dependencies});

  factory ModVersionDto.fromJson(Map<String, dynamic> json) =>
      _$ModVersionDtoFromJson(json);

  final List<ModDependencyDto> dependencies;
}

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
final class ModDependencyDto {
  const ModDependencyDto({required this.dependencyType, this.projectId});

  factory ModDependencyDto.fromJson(Map<String, dynamic> json) =>
      _$ModDependencyDtoFromJson(json);

  final String? projectId;
  final String dependencyType;
}
