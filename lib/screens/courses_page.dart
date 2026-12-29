import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../providers/course_provider.dart';
import '../widgets/course_card.dart';
import '../widgets/identity.dart';
import 'course_detail_page.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CourseProvider>().loadCourses();
    });
  }

  // Local visibility state for this course list.
  bool _showCourses = true;

  int _columnsFor(double width) {
    if (width < 600) return 1;
    if (width < 840) return 2;
    return 3;
  }

  Widget _buildCourseStatus(CourseProvider provider) {
    switch (provider.status) {
      case CourseStatus.initial:
        return Center(
          child: FilledButton.icon(
            onPressed: () => provider.loadCourses(),
            icon: const Icon(Icons.download),
            label: const Text('Muat Course'),
          ),
        );
      case CourseStatus.loading:
        return const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text('Memuat data course...'),
            ],
          ),
        );
      case CourseStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48),
                const SizedBox(height: 12),
                Text(
                  provider.errorMessage ?? 'Terjadi kesalahan.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => provider.loadCourses(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        );
      case CourseStatus.success:
        if (!_showCourses) return const SizedBox.shrink();
        return LayoutBuilder(
          builder: (context, constraints) {
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _columnsFor(constraints.maxWidth),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 150,
              ),
              itemCount: provider.courses.length,
              itemBuilder: (context, index) {
                final course = provider.courses[index];
                final favorites = context.watch<FavoritesProvider>();
                return CourseCard(
                  course: course,
                  isFavorite: favorites.isFavorite(course.code),
                  onFavoriteTap: () => context
                      .read<FavoritesProvider>()
                      .toggleFavorite(course.code),
                  onTap: () => _openDetail(context, course),
                );
              },
            );
          },
        );
    }
  }

  Future<void> _openDetail(BuildContext context, Course course) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => CourseDetailPage(course: course)),
    );
    if (result == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${course.title} dipilih sebagai favorite')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final courseProvider = context.watch<CourseProvider>();

    return Column(
      children: [
        const IdentityBanner(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              const Expanded(child: Text('Daftar mata kuliah')),
              IconButton(
                tooltip: _showCourses
                    ? 'Sembunyikan daftar'
                    : 'Tampilkan daftar',
                onPressed: () => setState(() => _showCourses = !_showCourses),
                icon: Icon(
                  _showCourses ? Icons.expand_less : Icons.expand_more,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            children: [
              OutlinedButton(
                onPressed: () =>
                    context.read<CourseProvider>().simulateLoading(),
                child: const Text('Simulasi Loading'),
              ),
              OutlinedButton(
                onPressed: () => context.read<CourseProvider>().simulateError(),
                child: const Text('Simulasi Error'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(child: _buildCourseStatus(courseProvider)),
      ],
    );
  }
}
