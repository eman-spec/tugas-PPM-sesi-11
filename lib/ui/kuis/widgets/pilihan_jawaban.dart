import 'package:flutter/material.dart';
import '../../core/motion.dart';

class PilihanJawaban extends StatelessWidget {
  final String huruf;
  final String teks;
  final bool terjawab;
  final bool benar;
  final bool dipilih;
  final VoidCallback onTap;

  const PilihanJawaban({
    super.key,
    this.huruf = '',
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
        warna = Colors.green.shade500;
      } else if (dipilih) {
        warna = Colors.red.shade500;
      }
    }
    final terwarnai = warna != Colors.white;
    final fg = terwarnai ? Colors.white : Colors.black87;
    return GestureDetector(
      onTap: terjawab ? null : onTap,
      child: AnimatedContainer(
        key: const Key('pilihan_container'),
        duration: Motion.atur(context, Motion.warnaJawaban),
        curve: Motion.kurvaWarna,
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        width: double.infinity,
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: terwarnai ? warna : Colors.grey.shade300, width: 1.5),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 6,
                offset: const Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor:
                  terwarnai ? Colors.white24 : Colors.indigo.shade50,
              child: Text(huruf,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: terwarnai ? Colors.white : Colors.indigo)),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Text(teks, style: TextStyle(fontSize: 16, color: fg))),
            if (terwarnai)
              Icon(benar ? Icons.check_circle : Icons.cancel, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
