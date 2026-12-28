import 'package:flutter/material.dart';

import 'course_card.dart';
import 'course_data.dart';
import 'course_detail_page.dart';
import 'identity.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  // Local visibility state for this course list.
  bool _showCourses = true;

  int _columnsFor(double width) {
    if (width < 600) return 1;
    if (width < 840) return 2;
    return 3;
  }

  Future<void> _openDetail(
    BuildContext context,
    Map<String, dynamic> course,
  ) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => CourseDetailPage(course: course)),
    );
    if (result == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${course['title']} dipilih sebagai favorite')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
        Expanded(
          child: _showCourses
              ? LayoutBuilder(
                  builder: (context, constraints) {
                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _columnsFor(constraints.maxWidth),
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 150,
                      ),
                      itemCount: courses.length,
                      itemBuilder: (context, index) {
                        final course = courses[index];
                        return CourseCard(
                          course: course,
                          onTap: () => _openDetail(context, course),
                        );
                      },
                    );
                  },
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
