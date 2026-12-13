import 'package:flutter/material.dart';
import 'package:minecraft_mod_list/common/layout/breakpoints.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/mod_list_screen.dart';
import 'package:minecraft_mod_list/l10n/app_localizations.dart';

/// Экран по адресу «/».
class ModHomeScreen extends StatelessWidget {
  const ModHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) return const ModListScreen();

    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Text(
          AppLocalizations.of(context).selectRecordHint,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
