# Tahap 11 - Async State dengan CourseProvider

## Status

`CourseProvider` menggunakan enum `CourseStatus`:

- `initial`: belum ada pemuatan.
- `loading`: data sedang dimuat.
- `success`: data course tersedia.
- `error`: pemuatan gagal dan `errorMessage` berisi penjelasan.

`loadCourses()` mengubah status menjadi loading, memanggil repository, lalu mengubah status menjadi success atau error. Kesalahan ditangani melalui `try/catch` dan seluruh perubahan UI diberitahukan dengan `notifyListeners()`.

## Simulasi sementara

Pada halaman Course:

- Tombol **Simulasi Loading** memanggil `simulateLoading()` dan menampilkan `CircularProgressIndicator`.
- Tombol **Simulasi Error** memanggil `simulateError()` dan menampilkan pesan error beserta tombol **Coba Lagi**.
- Tombol **Coba Lagi** memanggil `loadCourses()` sehingga provider mencoba repository lagi.

Setelah berhasil, UI menampilkan daftar course dari `provider.courses`. Pada pemakaian normal, `CoursesPage` memanggil `loadCourses()` sekali setelah frame pertama agar status initial/loading/success dapat diamati.
