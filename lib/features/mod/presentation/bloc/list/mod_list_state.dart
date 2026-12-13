import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Состояние подгрузки следующей страницы.
enum ModListPaging { idle, loading, failed }

/// Состояние экрана списка модов.
sealed class ModListState {
  const ModListState();
}

/// Первая страница загружается.
final class ModListLoading extends ModListState {
  const ModListLoading();
}

/// Список успешно загружен.
final class ModListLoaded extends ModListState {
  const ModListLoaded({
    required this.mods,
    required this.query,
    required this.hasMore,
    required this.nextOffset,
    this.paging = ModListPaging.idle,
    this.fromCache = false,
  });

  final List<ModModel> mods;
  final String query;
  final bool hasMore;
  final int nextOffset;
  final ModListPaging paging;
  final bool fromCache;

  bool get isEmpty => mods.isEmpty;

  ModListLoaded copyWith({
    List<ModModel>? mods,
    bool? hasMore,
    int? nextOffset,
    ModListPaging? paging,
    bool? fromCache,
  }) {
    return ModListLoaded(
      mods: mods ?? this.mods,
      query: query,
      hasMore: hasMore ?? this.hasMore,
      nextOffset: nextOffset ?? this.nextOffset,
      paging: paging ?? this.paging,
      fromCache: fromCache ?? this.fromCache,
    );
  }
}

/// Список не загрузился.
final class ModListError extends ModListState {
  const ModListError({required this.failure, required this.query});

  final LoadException failure;
  final String query;
}
