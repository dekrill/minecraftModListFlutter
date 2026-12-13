import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_mod_repository.dart';
import 'package:minecraft_mod_list/features/mod/presentation/bloc/list/mod_list_state.dart';

/// Cubit управления состоянием экрана списка модов.
class ModListCubit extends Cubit<ModListState> {
  ModListCubit(this._repository, {this.pageSize = 20})
    : super(const ModListLoading());

  final IModRepository _repository;
  final int pageSize;

  Timer? _searchDebounce;
  int _generation = 0;

  /// Загрузить первую страницу с запросом [query].
  Future<void> load({String query = ''}) async {
    _searchDebounce?.cancel();
    final generation = ++_generation;
    emit(const ModListLoading());

    try {
      final page = await _repository.getMods(query: query, limit: pageSize);
      if (isClosed || generation != _generation) return;
      emit(
        ModListLoaded(
          mods: page.items,
          query: query,
          hasMore: page.hasMore,
          nextOffset: page.items.length,
          fromCache: page.fromCache,
        ),
      );
    } on LoadException catch (failure) {
      if (isClosed || generation != _generation) return;
      emit(ModListError(failure: failure, query: query));
    }
  }

  /// Поиск с задержкой, чтобы не отправлять запрос на каждую букву.
  void search(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 350),
      () => load(query: query.trim()),
    );
  }

  /// Повторить загрузку после ошибки.
  Future<void> retry() async {
    final current = state;
    if (current is ModListError) {
      return load(query: current.query);
    }
    if (current is ModListLoaded) {
      return load(query: current.query);
    }
  }

  /// Догрузить следующую страницу.
  Future<void> loadMore() async {
    final current = state;
    if (current is! ModListLoaded) return;
    if (!current.hasMore || current.paging == ModListPaging.loading) return;

    final generation = _generation;
    emit(current.copyWith(paging: ModListPaging.loading));

    try {
      final page = await _repository.getMods(
        query: current.query,
        offset: current.nextOffset,
        limit: pageSize,
      );
      if (isClosed || generation != _generation) return;

      final knownIds = current.mods.map((mod) => mod.id).toSet();
      final fresh = page.items
          .where((mod) => knownIds.add(mod.id))
          .toList(growable: false);

      emit(
        current.copyWith(
          mods: [...current.mods, ...fresh],
          hasMore: page.hasMore,
          nextOffset: current.nextOffset + page.items.length,
          paging: ModListPaging.idle,
          fromCache: current.fromCache || page.fromCache,
        ),
      );
    } on LoadException {
      if (isClosed || generation != _generation) return;
      emit(current.copyWith(paging: ModListPaging.failed));
    }
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
