import 'package:course_explorer/models/course.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fromJson parses course fields and integral numeric credits', () {
    final course = Course.fromJson({
      'code': 'IF101',
      'title': 'Pemrograman Mobile',
      'credits': 3.0,
      'status': 'Wajib',
      'description': 'Membangun aplikasi Flutter.',
    });

    expect(course.code, 'IF101');
    expect(course.title, 'Pemrograman Mobile');
    expect(course.credits, 3);
    expect(course.status, 'Wajib');
  });

  test('fromJson accepts integer credits encoded as a string', () {
    final course = Course.fromJson({
      'code': 'IF102',
      'title': 'Basis Data',
      'credits': ' 3 ',
      'status': 'Wajib',
      'description': 'Perancangan basis data.',
    });

    expect(course.credits, 3);
  });

  test('fromJson rejects invalid required field types', () {
    expect(
      () => Course.fromJson({
        'code': 101,
        'title': 'Pemrograman Mobile',
        'credits': 3,
        'status': 'Wajib',
        'description': 'Membangun aplikasi Flutter.',
      }),
      throwsFormatException,
    );
    expect(
      () => Course.fromJson({
        'code': 'IF101',
        'title': 'Pemrograman Mobile',
        'credits': 3.5,
        'status': 'Wajib',
        'description': 'Membangun aplikasi Flutter.',
      }),
      throwsFormatException,
    );
  });
}
