import 'package:flutter/material.dart';
import '../../data/repositories/soal_repository.dart';
import '../core/motion.dart';
import '../kuis/kuis_screen.dart';

class KategoriScreen extends StatelessWidget {
  const KategoriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NusaKuis - Universitas Nusa Putra')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final k in SoalRepository.kategori)
            Card(
              child: ListTile(
                key: Key('kategori_${k.nama}'),
                contentPadding: const EdgeInsets.all(16),
                leading: Hero(
                  tag: 'kategori-${k.nama}',
                  child: CircleAvatar(
                      radius: 28,
                      backgroundColor: k.warna,
                      child: Icon(k.ikon, color: Colors.white, size: 30)),
                ),
                title: Text(k.nama, style: const TextStyle(fontSize: 20)),
                subtitle: const Text('3 soal'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(PageRouteBuilder(
                  transitionDuration: Motion.atur(context, Motion.hero),
                  reverseTransitionDuration: Motion.atur(context, Motion.hero),
                  pageBuilder: (_, _, _) => KuisScreen(kategori: k),
                  transitionsBuilder: (_, a, _, child) =>
                      FadeTransition(opacity: a, child: child),
                )),
              ),
            ),
        ],
      ),
    );
  }
}

