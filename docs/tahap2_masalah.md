# Tahap 2 - Masalah Shared State dengan `setState()`

## Demo

Halaman `PropDrillingDemoPage` menyimpan satu kumpulan favorite di parent:

```dart
final Set<String> _favoriteCodes = {};
```

Parent meneruskan `favoriteCodes` ke `_FavoriteSummary` dan `_CourseList`. Daftar lalu meneruskan status favorite serta callback ke setiap `_CourseRow`.

## Alur data

1. Pengguna menekan ikon hati pada `_CourseRow`.
2. `onFavoriteTap` memanggil callback yang dibuat `_CourseList` untuk kode course tersebut.
3. Callback itu memanggil `_toggleFavorite` milik `PropDrillingDemoPage`.
4. Parent memperbarui `_favoriteCodes` di dalam `setState()`.
5. Parent membangun ulang subtree; `_FavoriteSummary` membaca jumlah/kode terbaru dan `_CourseList` menghitung `isFavorite` terbaru untuk setiap row.

## Masalah yang terlihat

- State harus dimiliki ancestor yang dapat memperbarui ringkasan dan daftar sekaligus. Jika diletakkan di `_CourseRow`, ringkasan tidak dapat mengetahui perubahan tanpa menambah mekanisme komunikasi lain.
- `favoriteCodes` dan `onToggleFavorite` perlu diteruskan parent ke `_CourseList`, lalu `_CourseList` mengubahnya menjadi `isFavorite` dan `onFavoriteTap` untuk setiap `_CourseRow`. Nilai dan callback berulang di beberapa tingkat widget; inilah prop drilling.
- Contoh ini sengaja memakai satu sumber state, sehingga ringkasan dan ikon tetap sinkron. Risiko data tidak sinkron muncul bila tiap child membuat salinan state sendiri, bukan karena mekanisme demo saat ini.
- State hanya dimiliki route demo. Saat halaman demo ditutup lalu dibuka kembali, favorite mulai kosong; screen lain tidak mengakses state ini. Jika aplikasi perlu favorite lintas screen, owner perlu dinaikkan ke scope bersama atau memakai pengelola shared state.

## Membuka demo

Course Explorer > tombol demo local state > **Buka demo Prop Drilling**. Banner halaman menampilkan identitas `2415051054 - Kusuma`.
