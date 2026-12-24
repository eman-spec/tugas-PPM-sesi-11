import 'package:flutter/material.dart';
import '../../data/repositories/soal_repository.dart';
import '../core/motion.dart';
import '../kuis/kuis_screen.dart';

class KategoriScreen extends StatelessWidget {
  const KategoriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const repo = SoalRepository();
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                    colors: [Color(0xFF283593), Color(0xFF5C6BC0)]),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.quiz_rounded, color: Colors.white, size: 40),
                  SizedBox(height: 12),
                  Text('NusaKuis',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w800)),
                  SizedBox(height: 4),
                  Text('Seberapa kenal kamu dengan Universitas Nusa Putra?',
                      style: TextStyle(color: Colors.white70, fontSize: 15)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Pilih kategori',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            for (var i = 0; i < SoalRepository.kategori.length; i++)
              _Masuk(
                indeks: i,
                child: _KartuKategori(
                  k: SoalRepository.kategori[i],
                  jumlah: repo.soalUntuk(SoalRepository.kategori[i].nama).length,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Animasi masuk bertahap (slide + fade) untuk tiap kartu.
class _Masuk extends StatelessWidget {
  final int indeks;
  final Widget child;
  const _Masuk({required this.indeks, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Motion.atur(context, Duration(milliseconds: 400 + indeks * 150)),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 40 * (1 - v)), child: child),
      ),
      child: child,
    );
  }
}

class _KartuKategori extends StatelessWidget {
  final KategoriInfo k;
  final int jumlah;
  const _KartuKategori({required this.k, required this.jumlah});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.white,
        elevation: 2,
        shadowColor: k.warna.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          key: Key('kategori_${k.nama}'),
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.of(context).push(PageRouteBuilder(
            transitionDuration: Motion.atur(context, Motion.hero),
            reverseTransitionDuration: Motion.atur(context, Motion.hero),
            pageBuilder: (_, _, _) => KuisScreen(kategori: k),
            transitionsBuilder: (_, a, _, child) =>
                FadeTransition(opacity: a, child: child),
          )),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Hero(
                  tag: 'kategori-${k.nama}',
                  child: CircleAvatar(
                      radius: 32,
                      backgroundColor: k.warna,
                      child: Icon(k.ikon, color: Colors.white, size: 34)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(k.nama,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('$jumlah soal  \u2022  15 detik / soal',
                          style: TextStyle(color: Colors.grey.shade600)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 18, color: k.warna),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
