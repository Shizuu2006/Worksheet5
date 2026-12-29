import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../experiments/local_state_demo.dart';
import '../providers/course_provider.dart';
import '../widgets/identity.dart';
import 'courses_page.dart';
import 'favorites_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class ResponsiveShell extends StatefulWidget {
  const ResponsiveShell({super.key});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  // Shared by the shell's responsive navigation controls.
  int _index = 0;
  final List<Widget> _pages = const [
    HomePage(),
    CoursesPage(),
    FavoritesPage(),
    ProfilePage(),
  ];

  void _select(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final favoriteCount = context.watch<FavoritesProvider>().favoriteIds.length;

    return LayoutBuilder(
      builder: (context, c) {
        final expanded = c.maxWidth >= 840;
        final content = IndexedStack(index: _index, children: _pages);
        return Scaffold(
          appBar: AppBar(
            title: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Course Explorer'),
                Text(
                  '$studentId - $studentName',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
            actions: [
              Badge(
                label: Text('$favoriteCount'),
                isLabelVisible: favoriteCount > 0,
                child: const IconButton(
                  tooltip: 'Favorite',
                  icon: Icon(Icons.favorite),
                  onPressed: null,
                ),
              ),
              IconButton(
                tooltip: 'Demo local state',
                icon: const Icon(Icons.science),
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const LocalStateDemoPage(),
                  ),
                ),
              ),
            ],
          ),
          body: expanded
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: _index,
                      onDestinationSelected: _select,
                      labelType: NavigationRailLabelType.all,
                      destinations: const [
                        NavigationRailDestination(
                          icon: Icon(Icons.home),
                          label: Text('Home'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.school),
                          label: Text('Courses'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.favorite),
                          label: Text('Favorites'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.person),
                          label: Text('Profile'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: content),
                  ],
                )
              : content,
          bottomNavigationBar: expanded
              ? null
              : NavigationBar(
                  selectedIndex: _index,
                  onDestinationSelected: _select,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.school),
                      label: 'Courses',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.favorite),
                      label: 'Favorites',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
                ),
        );
      },
    );
  }
}
