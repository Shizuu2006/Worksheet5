import 'dart:convert';

import 'package:flutter/services.dart';

class CourseService {
  static const String _assetPath = 'assets/data/courses.json';

  Future<List<dynamic>> loadCourses() async {
    final jsonString = await rootBundle.loadString(_assetPath);
    final decoded = jsonDecode(jsonString);
    if (decoded is List<dynamic>) return decoded;
    throw const FormatException('Course asset must contain a JSON array.');
  }
}
