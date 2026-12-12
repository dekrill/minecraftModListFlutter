import 'package:minecraft_mod_list/features/mod/data/dto/mod_project_dto.dart';

/// Ответ детального экрана, собранный из нескольких адресов Modrinth.
final class ModDetailDto {
  const ModDetailDto({
    required this.project,
    required this.author,
    required this.dependencies,
  });

  final ModProjectDto project;
  final String author;
  final List<ModProjectDto> dependencies;
}
