import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Состояние экрана списка модов.
sealed class ModListState {
  const ModListState();
}

/// Загрузка данных списка
final class ModListLoading extends ModListState {
  const ModListLoading();
}

/// Список успешно загружен
final class ModListLoaded extends ModListState {
  const ModListLoaded({
    required this.mods,
    this.searchQuery = '',
  });

  final List<ModModel> mods;
  final String searchQuery;

  bool get isEmpty => mods.isEmpty;

  ModListLoaded copyWith({
    List<ModModel>? mods,
    String? searchQuery,
  }) {
    return ModListLoaded(
      mods: mods ?? this.mods,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

/// Ошибка загрузки списка
final class ModListError extends ModListState {
  const ModListError(this.message);

  final String message;
}
