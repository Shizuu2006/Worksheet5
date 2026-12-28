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
