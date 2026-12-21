import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/screens/blog_detail.dart';
import 'package:blog_app/screens/blog_editor.dart';
import 'package:blog_app/screens/home.dart';
import 'package:blog_app/screens/settings.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

List<Blog> get _blogs => BlogRepository.instance.getBlogs();

int _indexOf(GoRouterState state) =>
    _blogs.indexWhere((b) => '${b.id}' == state.pathParameters['id']);

GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    StatefulShellRoute(
      builder: (context, state, shell) => ScaffoldWithNavBar(shell: shell),
      // only the active tab is built, so Home reloads the blogs in initState() on every tab switch
      navigatorContainerBuilder: (context, shell, children) => children[shell.currentIndex],
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const Home(),
              routes: [
                GoRoute(
                  path: AppRoutes.blogDetail,
                  redirect: (context, state) => _indexOf(state) < 0 ? AppRoutes.home : null,
                  builder: (context, state) =>
                      BlogDetail(blogList: _blogs, index: _indexOf(state)),
                  routes: [
                    GoRoute(
                      path: AppRoutes.blogEdit,
                      builder: (context, state) => BlogEditor(blog: _blogs[_indexOf(state)]),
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
