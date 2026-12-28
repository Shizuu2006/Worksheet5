# Tahap 4 - ValueNotifier

## Implementasi

Demo favorite memakai `ValueNotifier<Set<String>>` pada `ValueNotifierDemoPage`:

```dart
final ValueNotifier<Set<String>> favoriteCodes =
    ValueNotifier<Set<String>>(const <String>{});
```

Saat tombol/filter kode ditekan, kode `set` lama disalin ke `Set` baru. Kode seperti `favoriteCodes.value = next` lalu mengassign objek koleksi baru, sehingga `ValueListenableBuilder` selalu dapat mendeteksi perubahan.

```dart
final next = Set<String>.of(favoriteCodes.value);
if (next.contains(code)) {
  next.remove(code);
} else {
  next.add(code);
}
favoriteCodes.value = next;
```

`ValueListenableBuilder<Set<String>>` membangun teks jumlah/kode favorite dan status filter chip dari nilai terbaru. Notifier dibuang pada lifecycle state melalui:

```dart
@override
void dispose() {
  favoriteCodes.dispose();
  super.dispose();
}

```

## Beda dengan `setState()`

- `setState()` menandai widget/State miliknya untuk rebuild pada kondisi berikutnya. Rebuild dapat mencakup parent subtree yang lebih besar.
- `ValueNotifier` menyimpan nilai dan memberi tahu listener. `ValueListenableBuilder` hanya membangun ulang bagian yang bergantung pada notifier.
- `setState()` cocok untuk state visual yang dimiliki satu widget dan perubahan yang jarang.
- `ValueNotifier` lebih tepat untuk nilai sederhana yang dibaca satu atau beberapa listener terpisah tanpa provider.
- Untuk koleksi, jangan hanya memanggil `clear()` atau `add()` lalu membiarkan referensi sama; assign `Set` baru agar dependensi mendeteksi perubahan dengan jelas.
