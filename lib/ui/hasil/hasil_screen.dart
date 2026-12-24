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
    final persen = total == 0 ? 0.0 : skor / total;
    final (pesan, ikon) = persen >= 1
        ? ('Sempurna! Kamu luar biasa!', Icons.emoji_events_rounded)
        : persen >= 0.6
            ? ('Bagus! Terus tingkatkan.', Icons.thumb_up_alt_rounded)
            : ('Ayo coba lagi!', Icons.menu_book_rounded);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: Motion.atur(context, Motion.hitungSkor),
                  curve: Curves.elasticOut,
                  builder: (_, v, child) => Transform.scale(scale: v, child: child),
                  child: CircleAvatar(
                      radius: 50,
                      backgroundColor: kategori.warna,
                      child: Icon(ikon, size: 56, color: Colors.white)),
                ),
                const SizedBox(height: 16),
                Text(pesan,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('Kategori ${kategori.nama}',
                    style: TextStyle(color: Colors.grey.shade600)),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                          color: kategori.warna.withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 6))
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text('Skor Akhir', style: TextStyle(fontSize: 16)),
                      TweenAnimationBuilder<int>(
                        tween: IntTween(begin: 0, end: skor),
                        duration: Motion.atur(context, Motion.hitungSkor),
                        curve: Motion.kurvaHitung,
                        builder: (context, nilai, _) => Text('$nilai',
                            key: const Key('skor_akhir'),
                            style: TextStyle(
                                fontSize: 80,
                                fontWeight: FontWeight.w800,
                                color: kategori.warna)),
                      ),
                      Text('dari $total'),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: kategori.warna),
                    onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (_) => KuisScreen(kategori: kategori))),
                    icon: const Icon(Icons.replay),
                    label: const Text('Ulangi Kuis'),
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((r) => r.isFirst),
                  child: const Text('Kembali ke Kategori'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
