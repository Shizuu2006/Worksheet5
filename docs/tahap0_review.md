# Tahap 0 - Review Project Course Explorer

## Identitas

- Nama: `Kusuma`
- NIM: `2415051054`
- Konstanta didefinisikan di `lib/identity.dart` dan ditampilkan pada AppBar utama serta banner identitas.

## Pemetaan `setState()`

| File | Data yang berubah | Widget/state yang ikut rebuild |
|---|---|---|
| `lib/responsive_shell.dart` | `_index`, halaman/tab aktif | `_ResponsiveShellState` membangun ulang shell, NavigationRail/NavigationBar, dan IndexedStack menampilkan halaman terkait |
| `lib/courses_page.dart` | `_showCourses`, visibilitas daftar course | `_CoursesPageState` membangun ulang header dan `Expanded`; daftar GridView tampil atau disembunyikan |
| `lib/experiments/local_state_demo.dart` | `_tapCount`, jumlah tombol ditekan | `_LocalStateDemoState` membangun ulang halaman demo, teks counter, dan kontrol lokal |
| `lib/experiments/local_state_demo.dart` | `_showDetails`, visibilitas detail | `_LocalStateDemoState` membangun ulang card; detail ditambah atau dihapus dari tampilan |
| `lib/experiments/prop_drilling_demo.dart` | `_favoriteCodes`, kumpulan kode course favorit | `_PropDrillingDemoPageState` membangun ulang ringkasan favorite, daftar course, dan status hati setiap row |
| `lib/experiments/lifting_state_demo.dart` | `_isFavorite`, status favorite pada satu course demo | `_LiftingStateDemoPageState` membangun ulang kartu, switch, dan teks status favorite |
| `lib/feedback_form.dart` | `_loading`, status proses pengiriman | `_FeedbackFormState` membangun ulang Form dan mengganti tombol dengan indikator loading |
| `lib/feedback_form.dart` | `_loading`, `_result`, status selesai dan hasil feedback | `_FeedbackFormState` membangun ulang Form, memulihkan tombol, dan menampilkan hasil feedback |
| `lib/home_page.dart` | `_showDetail`, visibilitas detail course pada Home | `_HomePageState` membangun ulang bagian detail dan `AnimatedSwitcher` |
| `lib/lab.dart` | `_fixed`, mode fixed pada eksperimen responsive Row | `_LabState` membangun ulang panel eksperimen dan SwitchListTile yang mengatur layout |

## Klasifikasi singkat

- **Local state:** `_showCourses`, `_tapCount`, `_showDetails`, `_loading`, `_result`, `_showDetail`, dan `_fixed` umumnya hanya dibutuhkan oleh widget pemiliknya.
- **Shared state kandidat:** daftar favorite (`_favoriteCodes`) serta nilai `_isFavorite` pada demo lifting state perlu dipertimbangkan sebagai shared state jika dipakai lintas beberapa screen.
- **Navigasi:** `_index` digunakan untuk sinkronisasi tab/rail pada satu shell, sehingga ownership-nya masih tepat di `ResponsiveShell`.

## Identifikasi perubahan Tahap 0

Tahap 0 hanya menambahkan identitas pada AppBar utama dan dokumen review ini. Navigasi, data course, favorite, dan state `setState()` tidak diubah.
