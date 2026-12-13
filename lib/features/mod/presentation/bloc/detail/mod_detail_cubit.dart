import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_mod_repository.dart';
import 'package:minecraft_mod_list/features/mod/presentation/bloc/detail/mod_detail_state.dart';

/// Cubit управления состоянием экрана детальной информации о моде.
class ModDetailCubit extends Cubit<ModDetailState> {
  ModDetailCubit(this._repository) : super(const ModDetailLoading());

  final IModRepository _repository;

  /// Загрузить информацию о моде по [id].
  Future<void> load(String id) async {
    emit(const ModDetailLoading());

    try {
      final details = await _repository.getModById(id);
      if (isClosed) return;
      if (details == null) {
        emit(ModDetailNotFound(id));
      } else {
        emit(ModDetailLoaded(details.mod, fromCache: details.fromCache));
      }
    } on LoadException catch (failure) {
      if (isClosed) return;
      emit(ModDetailError(id: id, failure: failure));
    }
  }

  /// Повторить загрузку после ошибки.
  Future<void> retry() async {
    final current = state;
    if (current is ModDetailError) {
      return load(current.id);
    }
  }
}
