import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:minecraft_mod_list/common/layout/breakpoints.dart';
import 'package:minecraft_mod_list/common/navigation/app_router.dart';
import 'package:minecraft_mod_list/common/platform/export_result.dart';
import 'package:minecraft_mod_list/features/mod/domain/mod_model.dart';
import 'package:minecraft_mod_list/features/mod/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/widgets/mod_card.dart';
import 'package:minecraft_mod_list/l10n/app_localizations.dart';

/// Экран избранного. Записи берутся из хранилища, сеть не нужна.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final expanded = Breakpoints.isExpanded(context);

    return BlocBuilder<FavoritesCubit, List<ModModel>>(
      builder: (context, items) => ScaffoldMessenger(
        child: Builder(
          builder: (context) => Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: !expanded,
              title: Text(l10n.favoritesTitle),
              actions: [
                IconButton(
                  onPressed: items.isEmpty ? null : () => _export(context),
                  tooltip: l10n.actionExportFavorites,
                  icon: const Icon(Icons.file_download_rounded),
                ),
                const SizedBox(width: 8),
              ],
            ),
            body: items.isEmpty
                ? Center(
                    child: Text(
                      l10n.favoritesEmpty,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 840),
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final mod = items[index];
                          return ModCard(
                            mod: mod,
                            onTap: () => _openDetail(context, mod.id),
                            trailing: IconButton(
                              tooltip: l10n.actionRemoveFavorite,
                              icon: const Icon(Icons.star_rounded),
                              onPressed: () =>
                                  context.read<FavoritesCubit>().toggle(mod),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, String id) {
    if (Breakpoints.isExpanded(context)) {
      context.go(AppRoutes.detail(id));
    } else {
      context.push(AppRoutes.detail(id));
    }
  }

  Future<void> _export(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<FavoritesCubit>().export();
    final message = switch (result) {
      SavedTo(:final path) => l10n.exportSavedTo(path),
      Downloaded() => l10n.exportDownloaded,
      NotSupported() => l10n.exportNotSupported,
      ExportFailed(:final reason) => l10n.exportFailed(reason),
    };
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}
