import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../course_data.dart';
import '../identity.dart';
import '../providers/course_provider.dart';

class ChangeNotifierDemoPage extends StatelessWidget {
  const ChangeNotifierDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Provider.of<FavoritesProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 6 - Provider')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const IdentityBanner(),
          const SizedBox(height: 16),
          ListenableBuilder(
            listenable: favorites,
            builder: (context, child) {
              return Text(
                'Jumlah favorite: ${favorites.favoriteIds.length}',
                style: Theme.of(context).textTheme.headlineMedium,
              );
            },
          ),
          const SizedBox(height: 8),
          ListenableBuilder(
            listenable: favorites,
            builder: (context, child) {
              final ids = favorites.favoriteIds;
              return Text(ids.isEmpty ? 'Belum ada favorite' : ids.join(', '));
            },
          ),
          const SizedBox(height: 16),
          for (final course in courses)
            ListenableBuilder(
              listenable: favorites,
              builder: (context, child) {
                final code = course['code'] as String;
                final isFavorite = favorites.isFavorite(code);
                return SwitchListTile(
                  title: Text(course['title'] as String),
                  subtitle: Text(code),
                  value: isFavorite,
                  onChanged: (_) => favorites.toggleFavorite(code),
                );
              },
            ),
          const SizedBox(height: 16),
          const Text(
            'FavoritesProvider disediakan di app root. ListenableBuilder '
            'mendengarkan perubahan notifier.',
          ),
        ],
      ),
    );
  }
}
