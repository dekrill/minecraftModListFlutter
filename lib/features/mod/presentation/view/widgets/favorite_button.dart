import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';
import 'package:minecraft_mod_list/features/mod/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:minecraft_mod_list/l10n/app_localizations.dart';

/// Звезда в шапке детали: добавить мод в избранное или убрать.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.mod});

  final ModModel mod;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selected = context.watch<FavoritesCubit>().contains(mod.id);

    return IconButton(
      onPressed: () => context.read<FavoritesCubit>().toggle(mod),
      tooltip: selected ? l10n.actionRemoveFavorite : l10n.actionAddFavorite,
      icon: Icon(selected ? Icons.star : Icons.star_border),
    );
  }
}
