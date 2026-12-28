# Tahap 7 - `context.watch()` dan `context.read()`

Pada `ChangeNotifierDemoPage`, `context.watch<FavoritesProvider>()` dipakai di `build()` untuk memperoleh favorite yang ditampilkan. Widget yang membangun nilai jumlah, daftar ID, dan switch bergantung pada provider, sehingga rebuild ketika `notifyListeners()` dipanggil.

Callback `SwitchListTile.onChanged` memakai `context.read<FavoritesProvider>()` untuk menjalankan `toggleFavorite()`. Aksi ini perlu akses provider, tetapi callback tidak perlu mendaftarkan dependency UI baru.

## Jika tertukar

- Memakai `read()` untuk nilai yang langsung ditampilkan tidak mendaftarkan listener. Setelah `notifyListeners()`, widget itu tidak otomatis rebuild dan tampilannya bisa stale sampai ada rebuild lain.
- Memakai `watch()` untuk mengambil provider di callback aksi mencampur pembacaan state dengan subscription UI. Hindari subscription dari handler; lakukan listening di `build()` dan gunakan `read()` saat aksi. Hal ini juga mencegah rebuild tambahan yang tidak dibutuhkan.
