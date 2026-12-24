import 'package:flutter/material.dart';

/// Semua durasi dan kurva animasi aplikasi ada di sini.
class Motion {
  static const Duration warnaJawaban = Duration(milliseconds: 400);
  static const Duration gantiSkor = Duration(milliseconds: 350);
  static const Duration hitungSkor = Duration(milliseconds: 1500);
  static const Duration hero = Duration(milliseconds: 450);
  static const Duration jedaSetelahJawab = Duration(milliseconds: 1200);
  /// Batas waktu per soal (fungsional, tidak ikut dinolkan).
  static const Duration batasWaktu = Duration(seconds: 15);

  static const Curve kurvaWarna = Curves.easeInOut;
  static const Curve kurvaSkor = Curves.easeOutBack;
  static const Curve kurvaHitung = Curves.easeOutCubic;

  /// Mengembalikan [Duration.zero] jika pengguna mematikan animasi.
  static Duration atur(BuildContext context, Duration d) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : d;
}
