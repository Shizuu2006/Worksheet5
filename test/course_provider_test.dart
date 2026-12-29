import 'package:course_explorer/models/course.dart';
import 'package:course_explorer/providers/course_provider.dart';
import 'package:course_explorer/repositories/course_repository.dart';
import 'package:course_explorer/services/course_service.dart';

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

class _CompleterCourseRepository extends CourseRepository {
  _CompleterCourseRepository(this.completer) : super(CourseService());

  final Completer<List<Course>> completer;

  @override
  Future<List<Course>> loadCourses() => completer.future;
}

class _FakeCourseRepository extends CourseRepository {
  _FakeCourseRepository(this.result, {this.error}) : super(CourseService());

  final List<Course>? result;
  final Object? error;

  @override
  Future<List<Course>> loadCourses() async {
    if (error != null) throw error!;
    return result ?? const [];
  }
}

void main() {
  test('toggleFavorite menambah/menghapus dan memanggil listener', () {
    final provider = CourseProvider(_FakeCourseRepository(const []));
    var notified = 0;
    provider.addListener(() => notified++);

    provider.toggleFavorite('IF101');
    expect(provider.isFavorite('IF101'), true);

    provider.toggleFavorite('IF101');
    expect(provider.isFavorite('IF101'), false);

    expect(notified, 2);
  });

  test('loadCourses mengubah status menjadi loading lalu success', () async {
    const course = Course(
      code: 'IF101',
      title: 'Pemrograman Mobile',
      credits: 3,
      status: 'Wajib',
      description: 'Deskripsi.',
    );
    final provider = CourseProvider(_FakeCourseRepository(const [course]));

    final future = provider.loadCourses();
    expect(provider.status, CourseStatus.loading);
    await future;

    expect(provider.status, CourseStatus.success);
    expect(provider.courses, hasLength(1));
  });

  test(
    'async completion tidak notifyListeners setelah provider dispose',
    () async {
      final completer = Completer<List<Course>>();
      final repository = _CompleterCourseRepository(completer);
      final provider = CourseProvider(repository);

      final loading = provider.loadCourses();
      provider.dispose();
      completer.complete(const []);

      await expectLater(loading, completes);
    },
  );

  test('loadCourses mengubah status menjadi error saat gagal', () async {
    final provider = CourseProvider(
      _FakeCourseRepository(const [], error: Exception('offline')),
    );

    await provider.loadCourses();

    expect(provider.status, CourseStatus.error);
    expect(provider.errorMessage, contains('offline'));
  });
}
