# Tahap 5 - ChangeNotifier dan ListenableBuilder

## FavoritesProvider

`FavoritesProvider` extends `ChangeNotifier` dan menyimpan course favorite sebagai `Set<String>` privat:

- `_favoriteIds` adalah satu sumber mutable internal.
- `favoriteIds` adalah getter read-only yang mengembalikan `Set.unmodifiable`.
- `isFavorite(String courseId)` memeriksa apakah ID ada di koleksi.
- `toggleFavorite(String courseId)` menambah atau menghapus ID lalu memanggil `notifyListeners()`.

Implementasi belum menggunakan package `provider`. Halaman demo membuat notifier sendiri sebagai instance State dan mendengarkannya menggunakan `ListenableBuilder`.

## Lifecycle

Notifier dibuang saat State demo dihentikan:

```dart
@override
void dispose() {
  favorites.dispose();
  super.dispose();
}
```

## Perubahan notifikasi

Setiap `toggleFavorite()` mengubah `_favoriteIds`, lalu memanggil `notifyListeners()`. `ListenableBuilder` membangun ulang hanya bagian UI yang terdaftar, misalnya jumlah favorite, daftar kode, dan status switch.
