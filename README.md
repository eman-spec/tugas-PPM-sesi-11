# NusaKuis

Kuis pengetahuan kampus Universitas Nusa Putra dengan animasi Flutter.

## Fitur animasi
- `Hero` ikon kategori (Kategori -> Kuis)
- `AnimatedContainer`: pilihan jawaban hijau (benar) / merah (salah)
- `AnimatedSwitcher` + `ValueKey(skor)`: angka skor berganti dengan animasi
- `AnimationController` + `SingleTickerProviderStateMixin`: bar waktu 15 detik (`stop()` saat menjawab, `dispose()` di `dispose()`)
- `TweenAnimationBuilder`: skor akhir menghitung naik dari 0
- Durasi/kurva ada di `lib/ui/core/motion.dart`; durasi 0 bila `MediaQuery.disableAnimationsOf(context)` true

## Menjalankan
```
flutter pub get
flutter run
flutter test
```

## Screenshot
Dijalankan di Chrome (`flutter run -d chrome`):

| Kategori | Kuis | Hasil |
|---|---|---|
| ![Kategori](screenshots/kategori.jpg) | ![Kuis](screenshots/kuis.png) | ![Hasil](screenshots/hasil.png) |

## Rekaman layar
[Tonton video demo (Hero, warna jawaban, bar waktu, skor)](screenshots/demo.mp4)

