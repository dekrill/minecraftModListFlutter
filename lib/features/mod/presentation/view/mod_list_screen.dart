import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:minecraft_mod_list/common/l10n/locale_cubit.dart';
import 'package:minecraft_mod_list/common/layout/breakpoints.dart';
import 'package:minecraft_mod_list/common/network/load_exception.dart';
import 'package:minecraft_mod_list/common/navigation/app_router.dart';
import 'package:minecraft_mod_list/common/theme/theme_cubit.dart';
import 'package:minecraft_mod_list/features/mod/presentation/bloc/list/mod_list_cubit.dart';
import 'package:minecraft_mod_list/features/mod/presentation/bloc/list/mod_list_state.dart';
import 'package:minecraft_mod_list/features/mod/presentation/utils/load_error_message.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/widgets/cache_banner.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/widgets/mod_card.dart';
import 'package:minecraft_mod_list/l10n/app_localizations.dart';

/// Главный экран со списком модов и поиском.
class ModListScreen extends StatefulWidget {
  const ModListScreen({super.key});

  @override
  State<ModListScreen> createState() => _ModListScreenState();
}

class _ModListScreenState extends State<ModListScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    final state = context.read<ModListCubit>().state;
    _searchController = TextEditingController(
      text: state is ModListLoaded ? state.query : '',
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.appTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: l10n.favoritesTitle,
            icon: const Icon(Icons.star_border_rounded),
            onPressed: () => _openFavorites(context),
          ),
          IconButton(
            tooltip: l10n.themeToggle,
            icon: Icon(
              theme.brightness == Brightness.dark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
          ),
          IconButton(
            tooltip: l10n.languageToggle,
            icon: const Icon(Icons.language_rounded),
            onPressed: () => context.read<LocaleCubit>().toggleLocale(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _searchController,
                  builder: (context, value, child) {
                    return TextField(
                      controller: _searchController,
                      onChanged: (query) =>
                          context.read<ModListCubit>().search(query),
                      decoration: InputDecoration(
                        hintText: l10n.searchPlaceholder,
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: value.text.isEmpty
                            ? null
                            : IconButton(
                                icon: const Icon(Icons.clear_rounded),
                                onPressed: () {
                                  _searchController.clear();
                                  context.read<ModListCubit>().search('');
                                },
                              ),
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: BlocBuilder<ModListCubit, ModListState>(
                  builder: (context, state) {
                    return switch (state) {
                      ModListLoading() => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      ModListError(:final failure) => _LoadErrorView(
                        failure: failure,
                        onRetry: () => context.read<ModListCubit>().retry(),
                      ),
                      ModListLoaded() => _buildLoaded(
                        context,
                        state,
                        l10n,
                        theme,
                        colorScheme,
                      ),
                    };
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    ModListLoaded state,
    AppLocalizations l10n,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final content = state.isEmpty
        ? _EmptyView(l10n: l10n, theme: theme, colorScheme: colorScheme)
        : NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.extentAfter < 400) {
                final cubit = context.read<ModListCubit>();
                final current = cubit.state;
                if (current is ModListLoaded &&
                    current.paging == ModListPaging.idle) {
                  cubit.loadMore();
                }
              }
              return false;
            },
            child: ListView.separated(
              key: PageStorageKey('mod_list_scroll_${state.query}'),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: state.mods.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == state.mods.length) {
                  return _ListFooter(state: state);
                }
                final mod = state.mods[index];
                return ModCard(
                  mod: mod,
                  onTap: () => _openDetail(context, mod.id),
                );
              },
            ),
          );

    if (!state.fromCache) return content;

    return Column(
      children: [
        const CacheBanner(),
        Expanded(child: content),
      ],
    );
  }

  void _openDetail(BuildContext context, String id) {
    if (Breakpoints.isExpanded(context)) {
      context.go(AppRoutes.detail(id));
    } else {
      context.push(AppRoutes.detail(id));
    }
  }

  void _openFavorites(BuildContext context) {
    if (Breakpoints.isExpanded(context)) {
      context.go(AppRoutes.favorites);
    } else {
      context.push(AppRoutes.favorites);
    }
  }
}

class _ListFooter extends StatelessWidget {
  const _ListFooter({required this.state});

  final ModListLoaded state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return switch (state.paging) {
      ModListPaging.loading => const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
      ModListPaging.failed => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(
              l10n.loadMoreFailed,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
            TextButton(
              onPressed: () => context.read<ModListCubit>().loadMore(),
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
      ModListPaging.idle => const SizedBox(height: 24),
    };
  }
}

class _LoadErrorView extends StatelessWidget {
  const _LoadErrorView({required this.failure, required this.onRetry});

  final LoadException failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 64,
              color: theme.colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              failure.message(l10n),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({
    required this.l10n,
    required this.theme,
    required this.colorScheme,
  });

  final AppLocalizations l10n;
  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64,
              color: colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noModsFound,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.noModsFoundHint,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
