import 'package:flutter/foundation.dart';
import '../../data/repositories/soal_repository.dart';
import '../../domain/models/soal.dart';

class KuisViewModel extends ChangeNotifier {
  final List<Soal> soal;
  KuisViewModel(String kategori, {SoalRepository repo = const SoalRepository()})
      : soal = repo.soalUntuk(kategori);

  int _index = 0;
  int _skor = 0;
  int? _dipilih;
  bool _terjawab = false;

  int get index => _index;
  int get skor => _skor;
  int? get dipilih => _dipilih;
  bool get terjawab => _terjawab;
  Soal get soalSaatIni => soal[_index];
  bool get terakhir => _index == soal.length - 1;

  /// [pilihan] null berarti waktu habis.
  void jawab(int? pilihan) {
    if (_terjawab) return;
    _terjawab = true;
    _dipilih = pilihan;
    if (pilihan == soalSaatIni.jawabanBenar) _skor += 10;
    notifyListeners();
  }

  void berikutnya() {
    if (terakhir) return;
    _index++;
    _dipilih = null;
    _terjawab = false;
    notifyListeners();
  }
}
