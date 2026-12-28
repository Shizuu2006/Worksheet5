import 'package:course_explorer/models/course.dart';
import 'package:course_explorer/repositories/course_repository.dart';
import 'package:course_explorer/services/course_service.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeCourseService extends CourseService {
  _FakeCourseService(this.records);

  final List<dynamic> records;

  @override
  Future<List<dynamic>> loadCourses() async => records;
}

void main() {
  test('maps raw service records to Course models', () async {
    final repository = CourseRepository(
      _FakeCourseService([
        {
          'code': 'IF101',
          'title': 'Pemrograman Mobile',
          'credits': 3,
          'status': 'Wajib',
          'description': 'Membangun aplikasi Flutter.',
        },
      ]),
    );

    final courses = await repository.loadCourses();

    expect(courses, hasLength(1));
    expect(courses.single, isA<Course>());
    expect(courses.single.code, 'IF101');
  });

  test('rejects a raw record that is not a JSON object', () async {
    final repository = CourseRepository(_FakeCourseService(['invalid']));

    expect(repository.loadCourses(), throwsFormatException);
  });
}
