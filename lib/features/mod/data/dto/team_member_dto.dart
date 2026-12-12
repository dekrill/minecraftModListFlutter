import 'package:json_annotation/json_annotation.dart';

part 'team_member_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
final class ModTeamMemberDto {
  const ModTeamMemberDto({required this.role, required this.user});

  factory ModTeamMemberDto.fromJson(Map<String, dynamic> json) =>
      _$ModTeamMemberDtoFromJson(json);

  final String role;
  final ModTeamUserDto user;
}

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
final class ModTeamUserDto {
  const ModTeamUserDto({required this.username});

  factory ModTeamUserDto.fromJson(Map<String, dynamic> json) =>
      _$ModTeamUserDtoFromJson(json);

  final String username;
}
