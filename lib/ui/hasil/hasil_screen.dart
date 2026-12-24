import 'package:flutter/material.dart';
import '../../data/repositories/soal_repository.dart';
import '../core/motion.dart';
import '../kuis/kuis_screen.dart';

class HasilScreen extends StatelessWidget {
  final KategoriInfo kategori;
  final int skor;
  final int total;
  const HasilScreen(
      {super.key, required this.kategori, required this.skor, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hasil'), automaticallyImplyLeading: false),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(kategori.ikon, size: 64, color: kategori.warna),
            const SizedBox(height: 16),
            const Text('Skor Akhir', style: TextStyle(fontSize: 20)),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: skor),
              duration: Motion.atur(context, Motion.hitungSkor),
              curve: Motion.kurvaHitung,
              builder: (context, nilai, _) => Text('$nilai',
                  key: const Key('skor_akhir'),
                  style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold)),
            ),
            Text('dari $total'),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => KuisScreen(kategori: kategori))),
              icon: const Icon(Icons.replay),
              label: const Text('Ulangi Kuis'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
              child: const Text('Kembali ke Kategori'),
            ),
          ],
        ),
      ),
    );
  }
}
