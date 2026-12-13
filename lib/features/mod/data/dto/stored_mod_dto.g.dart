// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_mod_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredModDto _$StoredModDtoFromJson(Map<String, dynamic> json) => StoredModDto(
  id: json['id'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  body: json['body'] as String,
  author: json['author'] as String,
  iconUrl: json['iconUrl'] as String,
  downloads: (json['downloads'] as num).toInt(),
  follows: (json['follows'] as num).toInt(),
  loaders: (json['loaders'] as List<dynamic>).map((e) => e as String).toList(),
  gameVersions: (json['gameVersions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  dependencies: (json['dependencies'] as List<dynamic>)
      .map((e) => StoredModDependencyDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StoredModDtoToJson(StoredModDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'description': instance.description,
      'body': instance.body,
      'author': instance.author,
      'iconUrl': instance.iconUrl,
      'downloads': instance.downloads,
      'follows': instance.follows,
      'loaders': instance.loaders,
      'gameVersions': instance.gameVersions,
      'dependencies': instance.dependencies.map((e) => e.toJson()).toList(),
    };

StoredModDependencyDto _$StoredModDependencyDtoFromJson(
  Map<String, dynamic> json,
) => StoredModDependencyDto(
  id: json['id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$StoredModDependencyDtoToJson(
  StoredModDependencyDto instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};
