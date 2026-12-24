import 'package:flutter/material.dart';
import '../../data/repositories/soal_repository.dart';
import '../core/motion.dart';
import '../hasil/hasil_screen.dart';
import 'kuis_view_model.dart';
import 'widgets/bar_waktu.dart';
import 'widgets/pilihan_jawaban.dart';

class KuisScreen extends StatefulWidget {
  final KategoriInfo kategori;
  const KuisScreen({super.key, required this.kategori});

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen>
    with SingleTickerProviderStateMixin {
  late final KuisViewModel vm = KuisViewModel(widget.kategori.nama);
  late final AnimationController _waktu =
      AnimationController(vsync: this, duration: Motion.batasWaktu);

  @override
  void initState() {
    super.initState();
    _waktu.addStatusListener((s) {
      if (s == AnimationStatus.completed) _jawab(null);
    });
    _waktu.forward();
  }

  @override
  void dispose() {
    _waktu.dispose();
    vm.dispose();
    super.dispose();
  }

  Future<void> _jawab(int? pilihan) async {
    if (vm.terjawab) return;
    _waktu.stop();
    vm.jawab(pilihan);
    await Future.delayed(Motion.atur(context, Motion.jedaSetelahJawab));
    if (!mounted) return;
    if (vm.terakhir) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => HasilScreen(
            kategori: widget.kategori, skor: vm.skor, total: vm.soal.length * 10),
      ));
    } else {
      vm.berikutnya();
      _waktu
        ..reset()
        ..forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.kategori;
    return Scaffold(
      appBar: AppBar(title: Text('Kuis ${k.nama}')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: vm,
          builder: (context, _) {
            final s = vm.soalSaatIni;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Hero(
                        tag: 'kategori-${k.nama}',
                        child: CircleAvatar(
                            radius: 28,
                            backgroundColor: k.warna,
                            child: Icon(k.ikon, color: Colors.white, size: 30)),
                      ),
                      const SizedBox(width: 12),
                      Text('Soal ${vm.index + 1} dari ${vm.soal.length}',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                            color: Colors.amber.shade100,
                            borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          children: [
                            Icon(Icons.star_rounded, color: Colors.amber.shade800),
                            const SizedBox(width: 4),
                            AnimatedSwitcher(
                              duration: Motion.atur(context, Motion.gantiSkor),
                              switchInCurve: Motion.kurvaSkor,
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(scale: anim, child: child),
                              child: Text('${vm.skor}',
                                  key: ValueKey(vm.skor),
                                  style: const TextStyle(
                                      fontSize: 24, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                        value: (vm.index + 1) / vm.soal.length,
                        minHeight: 5,
                        color: k.warna,
                        backgroundColor: k.warna.withValues(alpha: 0.15)),
                  ),
                  const SizedBox(height: 16),
                  BarWaktu(animasi: _waktu),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: k.warna,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                            color: k.warna.withValues(alpha: 0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 6))
                      ],
                    ),
                    child: Text(s.pertanyaan,
                        style: const TextStyle(
                            fontSize: 20,
                            height: 1.3,
                            color: Colors.white,
                            fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(height: 16),
                  for (var i = 0; i < s.pilihan.length; i++)
                    PilihanJawaban(
                      huruf: String.fromCharCode(65 + i),
                      teks: s.pilihan[i],
                      terjawab: vm.terjawab,
                      benar: i == s.jawabanBenar,
                      dipilih: vm.dipilih == i,
                      onTap: () => _jawab(i),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
