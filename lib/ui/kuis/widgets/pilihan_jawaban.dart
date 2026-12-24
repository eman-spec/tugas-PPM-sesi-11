import 'package:flutter/material.dart';
import '../../core/motion.dart';

class PilihanJawaban extends StatelessWidget {
  final String teks;
  final bool terjawab;
  final bool benar;
  final bool dipilih;
  final VoidCallback onTap;

  const PilihanJawaban({
    super.key,
    required this.teks,
    required this.terjawab,
    required this.benar,
    required this.dipilih,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color warna = Colors.white;
    if (terjawab) {
      if (benar) {
        warna = Colors.green.shade400;
      } else if (dipilih) {
        warna = Colors.red.shade400;
      }
    }
    final terwarnai = warna != Colors.white;
    return GestureDetector(
      onTap: terjawab ? null : onTap,
      child: AnimatedContainer(
        key: const Key('pilihan_container'),
        duration: Motion.atur(context, Motion.warnaJawaban),
        curve: Motion.kurvaWarna,
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Text(teks,
            style: TextStyle(
                fontSize: 16, color: terwarnai ? Colors.white : Colors.black87)),
      ),
    );
  }
}
