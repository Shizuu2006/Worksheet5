import '../models/course.dart';
import '../services/course_service.dart';

class CourseRepository {
  final CourseService _service;

  CourseRepository(this._service);

  Future<List<Course>> loadCourses() async {
    final records = await _service.loadCourses();
    return records
        .map((record) {
          if (record is! Map<String, dynamic>) {
            throw const FormatException('Course record must be a JSON object.');
          }
          return Course.fromJson(record);
        })
        .toList(growable: false);
  }
}
