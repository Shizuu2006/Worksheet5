# Tahap 14 - Course Explorer v2

## Integrasi fitur

Course Explorer v2 menggabungkan:

- Daftar course dengan status initial/loading/success/error.
- Halaman detail course.
- Halaman Favorites dengan tampilan kosong.
- Badge jumlah favorite pada AppBar.
- Identitas `2415051054 - Kusuma` pada banner/shell.
- `context.watch` untuk UI dan `context.read` untuk aksi callback.

## Batas data dan UI

Alur data aplikasi:

`CourseService -> CourseRepository -> CourseProvider -> Screen`.

- `CourseService` membaca dan decode asset JSON.
- `CourseRepository` mengubah record mentah menjadi `Course`.
- `CourseProvider` mengelola loading/success/error dan data course.
- `FavoritesProvider` mengelola ID favorite lintas screen.
- Screen dan widget menampilkan data serta memanggil metode provider; mereka tidak membaca asset, JSON, atau repository.

## Pemisahan tanggung jawab

Widget tidak:

- Memanggil `rootBundle` atau `jsonDecode`.
- Membuat atau mengubah `Course` melalui logika repository/service.
- Menyimpan daftar course dan daftar favorite sebagai dua sumber berbeda.

Widget melakukan navigasi, layout, status visual, dan pemanggilan aksi melalui Provider. Favorites tetap sinkron karena satu `FavoritesProvider` didaftarkan di app root.
