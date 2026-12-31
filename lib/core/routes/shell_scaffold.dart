import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Bottom navigation around the main pages of a role.
class ShellScaffold extends StatelessWidget {
  const ShellScaffold({super.key, required this.shell, required this.tabs});
  final StatefulNavigationShell shell;
  final List<(IconData, String)> tabs;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: shell,
    bottomNavigationBar: NavigationBar(
      selectedIndex: shell.currentIndex,
      onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
      destinations: [for (final (icon, label) in tabs) NavigationDestination(icon: Icon(icon), label: label)],
    ),
  );
}
