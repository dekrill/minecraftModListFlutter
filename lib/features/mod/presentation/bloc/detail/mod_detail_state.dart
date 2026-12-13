import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Состояние экрана детальной информации о моде.
sealed class ModDetailState {
  const ModDetailState();
}

/// Детали мода загружаются.
final class ModDetailLoading extends ModDetailState {
  const ModDetailLoading();
}

/// Детали мода успешно загружены.
final class ModDetailLoaded extends ModDetailState {
  const ModDetailLoaded(this.mod, {this.fromCache = false});

  final ModModel mod;
  final bool fromCache;
}

/// Мод с данным id не найден.
final class ModDetailNotFound extends ModDetailState {
  const ModDetailNotFound(this.id);

  final String id;
}

/// Детали не загрузились.
final class ModDetailError extends ModDetailState {
  const ModDetailError({required this.id, required this.failure});

  final String id;
  final LoadException failure;
}
