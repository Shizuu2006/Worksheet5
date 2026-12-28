import 'package:flutter/material.dart';

import '../course_data.dart';
import '../identity.dart';
import 'change_notifier_demo.dart';

class ValueNotifierDemoPage extends StatefulWidget {
  const ValueNotifierDemoPage({super.key});

  @override
  State<ValueNotifierDemoPage> createState() => _ValueNotifierDemoPageState();
}

class _ValueNotifierDemoPageState extends State<ValueNotifierDemoPage> {
  final ValueNotifier<Set<String>> favoriteCodes = ValueNotifier<Set<String>>(
    const <String>{},
  );

  void _toggleFavorite(String code) {
    final next = Set<String>.of(favoriteCodes.value);
    if (next.contains(code)) {
      next.remove(code);
    } else {
      next.add(code);
    }
    favoriteCodes.value = next;
  }

  @override
  void dispose() {
    favoriteCodes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ValueNotifierDemoPage (parent)');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahap 4 - ValueNotifier'),
        actions: [
          IconButton(
            tooltip: 'Demo ChangeNotifier',
            icon: const Icon(Icons.notifications_active),
            onPressed: () => Navigator.push<void>(
              context,
              MaterialPageRoute<void>(
                builder: (_) => const ChangeNotifierDemoPage(),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const IdentityBanner(),
          const SizedBox(height: 24),
          ValueListenableBuilder<Set<String>>(
            valueListenable: favoriteCodes,
            builder: (context, value, child) {
              debugPrint('build: ValueListenableBuilder -> $value');
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Jumlah favorite: ${value.length}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(value.isEmpty ? 'Belum ada favorite' : value.join(', ')),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final course in courses)
                ValueListenableBuilder<Set<String>>(
                  valueListenable: favoriteCodes,
                  builder: (context, favorites, child) {
                    final code = course['code'] as String;
                    final isFavorite = favorites.contains(code);
                    return FilterChip(
                      label: Text(code),
                      selected: isFavorite,
                      onSelected: (_) => _toggleFavorite(code),
                    );
                  },
                ),
            ],
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Bandingkan setState(): perubahan value hanya membangun ulang '
              'ValueListenableBuilder, tidak seluruh parent seperti setState().',
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
