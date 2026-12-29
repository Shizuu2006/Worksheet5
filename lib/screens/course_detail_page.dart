import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/identity.dart';

class CourseDetailPage extends StatelessWidget {
  final Course course;

  const CourseDetailPage({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final isFavorite = favorites.isFavorite(course.code);

    return Scaffold(
      appBar: AppBar(title: Text(course.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              course.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Kode: ${course.code}'),
            Text('SKS: ${course.credits}'),
            Text('Status: ${course.status}'),
            const SizedBox(height: 16),
            Text(course.description),
            const Divider(height: 32),
            const Text('Mahasiswa: $studentName'),
            const Text('NIM: $studentId'),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                context.read<FavoritesProvider>().toggleFavorite(course.code);
              },
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
              label: Text(
                isFavorite ? 'Hapus dari Favorite' : 'Pilih sebagai Favorite',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
