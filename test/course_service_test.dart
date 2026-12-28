import 'package:course_explorer/services/course_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads raw course records from the registered asset', () async {
    final records = await CourseService().loadCourses();

    expect(records, hasLength(6));
    expect(records.first, isA<Map<String, dynamic>>());
    expect((records.first as Map<String, dynamic>)['code'], 'IF101');
  });
}
