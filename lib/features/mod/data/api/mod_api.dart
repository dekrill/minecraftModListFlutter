import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_project_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_search_response_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_version_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/team_member_dto.dart';

/// Клиент API Modrinth: один метод на один адрес сервера.
final class ModApi {
  const ModApi(this._dio);

  final Dio _dio;

  Future<ModSearchResponseDto> searchMods({
    required String query,
    required int offset,
    required int limit,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/search',
      queryParameters: {
        'query': query,
        'offset': offset,
        'limit': limit,
        'index': query.isEmpty ? 'downloads' : 'relevance',
        'facets': jsonEncode([
          ['project_type:mod'],
        ]),
      },
    );

    return ModSearchResponseDto.fromJson(_asJsonObject(response.data));
  }

  Future<ModProjectDto> fetchProject(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/project/${Uri.encodeComponent(id)}',
    );

    return ModProjectDto.fromJson(_asJsonObject(response.data));
  }

  Future<ModVersionDto> fetchVersion(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/version/${Uri.encodeComponent(id)}',
    );

    return ModVersionDto.fromJson(_asJsonObject(response.data));
  }

  Future<List<ModTeamMemberDto>> fetchTeamMembers(String teamId) async {
    final response = await _dio.get<List<dynamic>>(
      '/team/${Uri.encodeComponent(teamId)}/members',
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty team response');
    }

    return data
        .map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Unexpected team member');
          }
          return ModTeamMemberDto.fromJson(item);
        })
        .toList(growable: false);
  }

  Map<String, dynamic> _asJsonObject(Object? data) {
    if (data is Map<String, dynamic>) {
      return data;
    }
    throw const FormatException('Unexpected response shape');
  }
}
