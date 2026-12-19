import 'package:flutter/material.dart';
import 'package:minecraft_mod_list/common/layout/breakpoints.dart';
import 'package:minecraft_mod_list/features/mod/presentation/view/mod_list_screen.dart';

/// Каркас вокруг списка и детали.
class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({super.key, required this.child});

  final Widget child;

  static const double _listWidth = 420;

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) return child;

    return Row(
      children: [
        const SizedBox(width: _listWidth, child: ModListScreen()),
        const VerticalDivider(width: 1),
        Expanded(child: child),
      ],
    );
  }
}
