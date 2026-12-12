// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_member_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModTeamMemberDto _$ModTeamMemberDtoFromJson(Map<String, dynamic> json) =>
    ModTeamMemberDto(
      role: json['role'] as String,
      user: ModTeamUserDto.fromJson(json['user'] as Map<String, dynamic>),
    );

ModTeamUserDto _$ModTeamUserDtoFromJson(Map<String, dynamic> json) =>
    ModTeamUserDto(username: json['username'] as String);
