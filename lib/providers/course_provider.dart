import 'package:flutter/foundation.dart';

import '../models/course.dart';
import '../repositories/course_repository.dart';

enum CourseStatus { initial, loading, success, error }

class CourseProvider extends ChangeNotifier {
  CourseProvider(this._repository);

  final CourseRepository _repository;

  CourseStatus status = CourseStatus.initial;
  List<Course> courses = const [];
  String? errorMessage;

  Future<void> loadCourses() async {
    status = CourseStatus.loading;
    errorMessage = null;
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 500));

    try {
      courses = await _repository.loadCourses();
      status = CourseStatus.success;
    } catch (error) {
      courses = const [];
      status = CourseStatus.error;
      errorMessage = 'Gagal memuat course: $error';
    }
    notifyListeners();
  }

  void simulateLoading() {
    status = CourseStatus.loading;
    errorMessage = null;
    notifyListeners();
  }

  void simulateError() {
    status = CourseStatus.error;
    courses = const [];
    errorMessage = 'Simulasi error: course tidak dapat dimuat.';
    notifyListeners();
  }

  final Set<String> favorites = {};

  bool isFavorite(String code) => favorites.contains(code);

  void toggleFavorite(String code) {
    if (favorites.contains(code)) {
      favorites.remove(code);
    } else {
      favorites.add(code);
    }
    notifyListeners();
  }
}

class FavoritesProvider extends ChangeNotifier {
  // Private mutable source of truth.
  final Set<String> _favoriteIds = {};

  // Read-only snapshot so widgets and caller code cannot mutate it directly.
  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  bool isFavorite(String courseId) => _favoriteIds.contains(courseId);

  void toggleFavorite(String courseId) {
    if (_favoriteIds.contains(courseId)) {
      _favoriteIds.remove(courseId);
    } else {
      _favoriteIds.add(courseId);
    }
    notifyListeners();
  }
}
