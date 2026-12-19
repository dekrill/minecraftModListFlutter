import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:minecraft_mod_list/common/layout/adaptive_shell.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/favorites_screen.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/mod_detail_screen.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/mod_home_screen.dart';
import 'package:minecraft_mod_list/l10n/app_localizations.dart';

/// Адреса экранов приложения.
abstract final class AppRoutes {
  static const String list = '/';
  static const String favorites = '/favorites';

  static String detail(String id) => '/mod/$id';
}

/// Конфигурация маршрутизации приложения на базе [GoRouter].
abstract final class AppRouter {
  static final GoRouter router = _createRouter();

  static GoRouter _createRouter() {
    GoRouter.optionURLReflectsImperativeAPIs = true;

    return GoRouter(
      initialLocation: AppRoutes.list,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AdaptiveShell(child: child),
          routes: [
            GoRoute(
              path: AppRoutes.list,
              builder: (context, state) => const ModHomeScreen(),
              routes: [
                GoRoute(
                  path: 'favorites',
                  builder: (context, state) => const FavoritesScreen(),
                ),
                GoRoute(
                  path: 'mod/:id',
                  builder: (context, state) {
                    final id = state.pathParameters['id'] ?? '';
                    return ModDetailScreen(key: ValueKey(id), modId: id);
                  },
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const _NotFoundScreen(),
    );
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).appTitle)),
      body: Center(child: Text(AppLocalizations.of(context).modNotFound)),
    );
  }
}
