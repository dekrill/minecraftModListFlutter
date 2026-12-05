import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_mod_repository.dart';
import 'package:minecraft_mod_list/features/mod/presentation/bloc/list/mod_list_state.dart';

/// Cubit управления состоянием экрана списка модов.
class ModListCubit extends Cubit<ModListState> {
  ModListCubit(this._repository) : super(const ModListLoading());

  final IModRepository _repository;

  /// Загрузить начальный список модов
  Future<void> load() async {
    emit(const ModListLoading());
    try {
      final mods = await _repository.getMods();
      if (isClosed) return;
      emit(ModListLoaded(
        mods: mods,
        searchQuery: '',
      ));
    } catch (_) {
      if (isClosed) return;
      emit(const ModListError('errorLoadingMods'));
    }
  }

  /// Поиск модов через репозиторий
  Future<void> search(String query) async {
    try {
      final mods = await _repository.getMods(query: query);
      if (isClosed) return;
      emit(ModListLoaded(
        mods: mods,
        searchQuery: query,
      ));
    } catch (_) {
      if (isClosed) return;
      emit(const ModListError('errorLoadingMods'));
    }
  }
}
