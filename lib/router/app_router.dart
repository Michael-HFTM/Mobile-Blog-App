import 'package:blog_app/models/blog.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/screens/blog_detail.dart';
import 'package:blog_app/screens/blog_editor.dart';
import 'package:blog_app/screens/home.dart';
import 'package:blog_app/screens/settings.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

Blog? _blogOf(BuildContext context, GoRouterState state) => context
    .read<BlogProvider>()
    .blogs
    .where((b) => '${b.id}' == state.pathParameters['id'])
    .firstOrNull;

GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => ScaffoldWithNavBar(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const Home(),
              routes: [
                GoRoute(
                  path: AppRoutes.blogDetail,
                  redirect: (context, state) =>
                      _blogOf(context, state) == null ? AppRoutes.home : null,
                  builder: (context, state) => BlogDetail(id: _blogOf(context, state)!.id),
                  routes: [
                    GoRoute(
                      path: AppRoutes.blogEdit,
                      builder: (context, state) => BlogEditor(blog: _blogOf(context, state)),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: AppRoutes.create, builder: (context, state) => const BlogEditor()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: AppRoutes.settings, builder: (context, state) => const Settings()),
          ],
        ),
      ],
    ),
  ],
);

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const _items = [
    (icon: Icons.list, label: "Blogs"),
    (icon: Icons.add, label: "Neuer Beitrag"),
    (icon: Icons.settings, label: "Einstellungen"),
  ];

  // tapping the active tab again returns to that tab's start page
  void _select(int i) => shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width >= 600) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _select,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final item in _items)
                  NavigationRailDestination(icon: Icon(item.icon), label: Text(item.label)),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      );
    }
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _select,
        destinations: [
          for (final item in _items)
            NavigationDestination(icon: Icon(item.icon), label: item.label),
        ],
      ),
    );
  }
}
