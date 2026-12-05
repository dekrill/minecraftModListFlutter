// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mod_project_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModProjectDto _$ModProjectDtoFromJson(Map<String, dynamic> json) =>
    ModProjectDto(
      id: json['id'] as String,
      slug: json['slug'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      body: json['body'] as String,
      downloads: (json['downloads'] as num).toInt(),
      followers: (json['followers'] as num).toInt(),
      gameVersions: (json['game_versions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      loaders: (json['loaders'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      team: json['team'] as String,
      versions: (json['versions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      iconUrl: json['icon_url'] as String?,
    );
