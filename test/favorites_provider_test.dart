import 'package:course_explorer/providers/course_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('satu FavoritesProvider sinkron lintas screen', () {
    final favorites = FavoritesProvider();

    favorites.toggleFavorite('IF101');

    expect(favorites.isFavorite('IF101'), isTrue);
    expect(favorites.favoriteIds, {'IF101'});

    favorites.toggleFavorite('IF101');

    expect(favorites.isFavorite('IF101'), isFalse);
    expect(favorites.favoriteIds, isEmpty);
  });
}
