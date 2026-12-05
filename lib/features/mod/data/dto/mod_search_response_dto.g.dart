// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mod_search_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModSearchResponseDto _$ModSearchResponseDtoFromJson(
  Map<String, dynamic> json,
) => ModSearchResponseDto(
  hits: (json['hits'] as List<dynamic>)
      .map((e) => ModHitDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  offset: (json['offset'] as num).toInt(),
  totalHits: (json['total_hits'] as num).toInt(),
);
