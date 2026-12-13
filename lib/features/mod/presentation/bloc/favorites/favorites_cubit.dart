import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minecraft_mod_list/common/platform/export_result.dart';
import 'package:minecraft_mod_list/features/mod/domain/i_favorites_repository.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';

/// Избранное. Состояние — сами записи, чтобы экран работал без сети.
class FavoritesCubit extends Cubit<List<ModModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final IFavoritesRepository _repository;

  Future<void> load() async {
    final items = await _repository.getAll();
    if (!isClosed) emit(items);
  }

  bool contains(String id) => state.any((item) => item.id == id);

  Future<void> toggle(ModModel mod) async {
    final next = contains(mod.id)
        ? [
            for (final item in state)
              if (item.id != mod.id) item,
          ]
        : [...state, mod];
    emit(next);
    await _repository.saveAll(next);
  }

  Future<ExportResult> export() => _repository.export(state);
}
