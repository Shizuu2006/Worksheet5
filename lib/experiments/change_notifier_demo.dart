import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../course_data.dart';
import '../identity.dart';
import '../providers/course_provider.dart';

class ChangeNotifierDemoPage extends StatelessWidget {
  const ChangeNotifierDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch subscribes this UI to changes so the values below stay current.
    final favorites = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 7 - watch vs read')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const IdentityBanner(),
          const SizedBox(height: 16),
          Text(
            'Jumlah favorite: ${favorites.favoriteIds.length}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            favorites.favoriteIds.isEmpty
                ? 'Belum ada favorite'
                : favorites.favoriteIds.join(', '),
          ),
          const SizedBox(height: 16),
          for (final course in courses)
            SwitchListTile(
              title: Text(course['title'] as String),
              subtitle: Text(course['code'] as String),
              value: favorites.isFavorite(course['code'] as String),
              onChanged: (_) {
                // read performs the action without subscribing from a callback.
                context.read<FavoritesProvider>().toggleFavorite(
                  course['code'] as String,
                );
              },
            ),
          const SizedBox(height: 16),
          const Text(
            'watch menjaga UI tetap tersinkron; read dipakai untuk aksi favorite.',
          ),
        ],
      ),
    );
  }
}
