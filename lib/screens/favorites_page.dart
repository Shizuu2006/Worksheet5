import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/course_provider.dart';
import '../widgets/identity.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final courseProvider = context.watch<CourseProvider>();

    if (favorites.favoriteIds.isEmpty) {
      return const Column(
        children: [
          IdentityBanner(),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 48),
                  SizedBox(height: 12),
                  Text('Belum ada course favorit.'),
                ],
              ),
            ),
          ),
        ],
      );
    }

    final favoriteCourses = courseProvider.courses
        .where((course) => favorites.isFavorite(course.code))
        .toList(growable: false);

    return Column(
      children: [
        const IdentityBanner(),
        Expanded(
          child: favoriteCourses.isEmpty
              ? const Center(
                  child: Text('Favorite belum dapat dipetakan ke course.'),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: favoriteCourses.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final course = favoriteCourses[index];
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                      title: Text(course.title),
                      subtitle: Text('${course.code} - ${course.credits} SKS'),
                      trailing: IconButton(
                        tooltip: 'Hapus dari favorite',
                        icon: const Icon(Icons.favorite, color: Colors.red),
                        onPressed: () => context
                            .read<FavoritesProvider>()
                            .toggleFavorite(course.code),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
