import 'package:json_annotation/json_annotation.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/stored_mod_dto.dart';

part 'stored_mod_page_dto.g.dart';

@JsonSerializable(explicitToJson: true)
final class StoredModPageDto {
  const StoredModPageDto({required this.items, required this.hasMore});

  factory StoredModPageDto.fromJson(Map<String, dynamic> json) =>
      _$StoredModPageDtoFromJson(json);

  Map<String, dynamic> toJson() => _$StoredModPageDtoToJson(this);

  final List<StoredModDto> items;
  final bool hasMore;
}
