// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_mod_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredModPageDto _$StoredModPageDtoFromJson(Map<String, dynamic> json) =>
    StoredModPageDto(
      items: (json['items'] as List<dynamic>)
          .map((e) => StoredModDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
    );

Map<String, dynamic> _$StoredModPageDtoToJson(StoredModPageDto instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'hasMore': instance.hasMore,
    };
