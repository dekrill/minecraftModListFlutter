import 'package:dio/dio.dart';
import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/features/mod/data/api/mod_api.dart';
import 'package:minecraft_mod_list/features/mod/data/data_sources/i_mod_data_source.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_detail_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_project_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_search_response_dto.dart';
import 'package:minecraft_mod_list/features/mod/data/dto/mod_version_dto.dart';

/// Сетевой источник данных: ходит в [ModApi] и переводит сбои в [LoadException].
final class NetworkModDataSource implements IModDataSource {
  const NetworkModDataSource(this._api);

  final ModApi _api;

  @override
  Future<ModSearchResponseDto> searchMods({
    required String query,
    required int offset,
    required int limit,
  }) {
    return _guard(
      () => _api.searchMods(query: query, offset: offset, limit: limit),
    );
  }

  @override
  Future<ModDetailDto> getModDetail(String id) {
    return _guard(() async {
      final project = await _api.fetchProject(id);
      final related = await Future.wait<Object>([
        _resolveAuthor(project.team),
        _resolveDependencies(project.versions),
      ], eagerError: true);

      return ModDetailDto(
        project: project,
        author: related[0] as String,
        dependencies: related[1] as List<ModProjectDto>,
      );
    });
  }

  Future<String> _resolveAuthor(String teamId) async {
    try {
      final members = await _guard(() => _api.fetchTeamMembers(teamId));
      if (members.isEmpty) {
        return '';
      }

      for (final role in const ['Owner', 'Project Lead']) {
        for (final member in members) {
          if (member.role == role) {
            return member.user.username;
          }
        }
      }

      return members.first.user.username;
    } on LoadException {
      return '';
    }
  }

  Future<List<ModProjectDto>> _resolveDependencies(
    List<String> versions,
  ) async {
    if (versions.isEmpty) {
      return const [];
    }

    final ModVersionDto version;
    try {
      version = await _guard(() => _api.fetchVersion(versions.last));
    } on LoadException {
      return const [];
    }

    final ids = version.dependencies
        .where((item) => item.dependencyType == 'required')
        .map((item) => item.projectId)
        .whereType<String>()
        .toSet()
        .take(6)
        .toList(growable: false);

    if (ids.isEmpty) {
      return const [];
    }

    final projects = await Future.wait(
      ids.map((id) async {
        try {
          return await _guard(() => _api.fetchProject(id));
        } on LoadException {
          return null;
        }
      }),
    );

    return projects.whereType<ModProjectDto>().toList(growable: false);
  }

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw _mapDioException(error);
    } on FormatException {
      throw const LoadBadResponseException();
    } on TypeError {
      throw const LoadBadResponseException();
    }
  }

  LoadException _mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const LoadTimeoutException();
      case DioExceptionType.badResponse:
      case DioExceptionType.transformTimeout:
        final status = error.response?.statusCode;
        if (status == null) {
          return const LoadBadResponseException();
        }
        if (status == 404) {
          return const LoadNotFoundException();
        }
        if (status == 429) {
          return const LoadRateLimitException();
        }
        if (status >= 500) {
          return LoadServerException(status);
        }
        return LoadBadResponseException(status);
      case DioExceptionType.badCertificate:
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return const LoadNetworkException();
      case DioExceptionType.cancel:
        return const LoadNetworkException();
    }
  }
}
