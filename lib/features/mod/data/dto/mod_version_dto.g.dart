// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mod_version_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModVersionDto _$ModVersionDtoFromJson(Map<String, dynamic> json) =>
    ModVersionDto(
      dependencies: (json['dependencies'] as List<dynamic>)
          .map((e) => ModDependencyDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

ModDependencyDto _$ModDependencyDtoFromJson(Map<String, dynamic> json) =>
    ModDependencyDto(
      dependencyType: json['dependency_type'] as String,
      projectId: json['project_id'] as String?,
    );
