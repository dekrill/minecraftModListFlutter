import 'package:json_annotation/json_annotation.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_hit_dto.dart';

part 'mod_search_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
final class ModSearchResponseDto {
  const ModSearchResponseDto({
    required this.hits,
    required this.offset,
    required this.totalHits,
  });

  factory ModSearchResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ModSearchResponseDtoFromJson(json);

  final List<ModHitDto> hits;
  final int offset;
  final int totalHits;
}
