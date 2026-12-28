import 'package:flutter/material.dart';

import '../course_data.dart';
import '../identity.dart';
import '../providers/course_provider.dart';

class ChangeNotifierDemoPage extends StatefulWidget {
  const ChangeNotifierDemoPage({super.key});

  @override
  State<ChangeNotifierDemoPage> createState() => _ChangeNotifierDemoPageState();
}

class _ChangeNotifierDemoPageState extends State<ChangeNotifierDemoPage> {
  final FavoritesProvider favorites = FavoritesProvider();

  @override
  void dispose() {
    favorites.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tahap 5 - ChangeNotifier')),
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
            'FavoritesProvider memanggil notifyListeners() setelah perubahan. '
            'ListenableBuilder mendengarkan notifier tanpa package provider.',
          ),
        ],
      ),
    );
  }
}
