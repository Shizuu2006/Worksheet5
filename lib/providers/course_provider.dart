import 'package:flutter/foundation.dart';

class CourseProvider extends ChangeNotifier {
  // Intended application-wide favorite state; not wired into the UI yet.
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
