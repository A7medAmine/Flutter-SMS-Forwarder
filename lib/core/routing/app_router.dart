import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/rules/presentation/rules_screen.dart';
import '../../features/rules/presentation/rule_editor_screen.dart';
import '../../features/history/presentation/history_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/settings/presentation/telegram_settings_screen.dart';
import '../../features/settings/presentation/email_settings_screen.dart';
import '../../features/settings/presentation/sms_settings_screen.dart';
import '../../features/about/presentation/about_screen.dart';
import '../../features/logs/presentation/logs_screen.dart';
import '../../features/templates/presentation/templates_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/dashboard',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: DashboardScreen(),
            ),
          ),
          GoRoute(
            path: '/rules',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: RulesScreen(),
            ),
            routes: [
              GoRoute(
                path: 'edit/:id',
                builder: (context, state) {
                  final id = int.tryParse(state.pathParameters['id'] ?? '');
                  return RuleEditorScreen(ruleId: id);
                },
              ),
              GoRoute(
                path: 'new',
                builder: (context, state) => const RuleEditorScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/history',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HistoryScreen(),
            ),
          ),
          GoRoute(
            path: '/settings',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SettingsScreen(),
            ),
            routes: [
          GoRoute(
            path: 'telegram',
            builder: (context, state) => const TelegramSettingsScreen(),
          ),
          GoRoute(
            path: 'email',
            builder: (context, state) => const EmailSettingsScreen(),
          ),
          GoRoute(
            path: 'sms',
            builder: (context, state) => const SmsSettingsScreen(),
          ),
              GoRoute(
                path: 'templates',
                builder: (context, state) => const TemplatesScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/about',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AboutScreen(),
            ),
          ),
          GoRoute(
            path: '/logs',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: LogsScreen(),
            ),
          ),
        ],
      ),
    ],
  );
});

class AppShell extends ConsumerWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/rules')) return 1;
    if (location.startsWith('/history')) return 2;
    if (location.startsWith('/settings')) return 3;
    if (location.startsWith('/about')) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).uri.toString();
    final showNav = !location.contains('/edit/') &&
        !location.contains('/new') &&
        !location.contains('/telegram') &&
        !location.contains('/email') &&
        !location.contains('/sms') &&
        !location.contains('/templates') &&
        !location.contains('/logs');

    return Scaffold(
      body: child,
      bottomNavigationBar: showNav
          ? NavigationBar(
              selectedIndex: _currentIndex(context),
              onDestinationSelected: (index) {
                switch (index) {
                  case 0:
                    context.go('/dashboard');
                  case 1:
                    context.go('/rules');
                  case 2:
                    context.go('/history');
                  case 3:
                    context.go('/settings');
                  case 4:
                    context.go('/about');
                }
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.rule_outlined),
                  selectedIcon: Icon(Icons.rule),
                  label: 'Rules',
                ),
                NavigationDestination(
                  icon: Icon(Icons.history_outlined),
                  selectedIcon: Icon(Icons.history),
                  label: 'History',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: 'Settings',
                ),
                NavigationDestination(
                  icon: Icon(Icons.info_outline),
                  selectedIcon: Icon(Icons.info),
                  label: 'About',
                ),
              ],
            )
          : null,
    );
  }
}
