# Tahap 15 - Debugging State

## Audit pola

- Semua mutation provider memanggil `notifyListeners()` pada toggle/simulasi/loading/success/error.
- `context.watch()` dipakai untuk nilai UI yang harus rebuild.
- `context.read()` dipakai untuk aksi pada callback `onPressed` atau `onChanged`.
- `FavoritesProvider` dan `CourseProvider` didaftarkan di `MultiProvider` di atas `MaterialApp`, sehingga tidak terjadi `ProviderNotFoundException` pada screen utama.
- `loadCourses()` dipanggil dari `WidgetsBinding.addPostFrameCallback` pada `initState`, bukan langsung di `build()`.
- `CoursesPage` memeriksa `mounted` sebelum pemanggilan post-frame dan `CourseDetailPage` memeriksa `context.mounted` setelah pop.
- `CourseProvider` sekarang memiliki lifecycle guard agar async load tidak memperbarui provider setelah dispose.

## Contoh bug reproducible

### Simulasi lama

Jalankan `CourseProvider.loadCourses()` dengan repository yang menunda Future. Kemudian panggil `CourseProvider.dispose()` sebelum Future selesai. Setelah Future diselesaikan, implementasi lama memanggil `notifyListeners()` meskipun notifier sudah disposed.

### Gejala

Diperkirakan muncul exception seperti:

`A CourseProvider was used after being disposed.`

atau

`ChangeNotifier has been disposed.`

Hasilnya dapat berupa exception async dan state yang tidak lagi perlu diperbarui.

### Perbaikan

Tambahkan `_disposed` dan `dispose()` pada `CourseProvider`:

```dart
bool _disposed = false;

@override
void dispose() {
  _disposed = true;
  super.dispose();
}
```

Pada `loadCourses()`, hentikan proses jika provider sudah disposed, dan panggil `notifyListeners()` hanya jika `_disposed == false`.

### Bukti test

Test pada `test/course_provider_test.dart` memakai `Completer<List<Course>>`. Provider dipanggil `dispose()` lalu Future diselesaikan. Test lulus dengan `loading` Future selesai tanpa exception atau listener setelah dispose.
