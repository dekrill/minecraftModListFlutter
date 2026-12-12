// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mod_hit_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModHitDto _$ModHitDtoFromJson(Map<String, dynamic> json) => ModHitDto(
  projectId: json['project_id'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  author: json['author'] as String,
  downloads: (json['downloads'] as num).toInt(),
  follows: (json['follows'] as num).toInt(),
  categories: (json['categories'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  versions: (json['versions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  iconUrl: json['icon_url'] as String?,
);
