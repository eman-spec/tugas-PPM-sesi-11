import 'package:flutter/material.dart';
import '../../core/motion.dart';

class BarWaktu extends StatelessWidget {
  final Animation<double> animasi; // 0 -> 1 selama 15 detik
  const BarWaktu({super.key, required this.animasi});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animasi,
      builder: (context, _) {
        final sisa = 1 - animasi.value;
        final detik = (sisa * Motion.batasWaktu.inSeconds).ceil();
        final warna = Color.lerp(Colors.red, Colors.green, sisa)!;
        return Row(
          children: [
            Icon(Icons.timer_outlined, color: warna),
            const SizedBox(width: 8),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  key: const Key('bar_waktu'),
                  value: sisa,
                  minHeight: 14,
                  color: warna,
                  backgroundColor: Colors.grey.shade300,
                ),
              ),
            ),
            SizedBox(
              width: 42,
              child: Text('${detik}s',
                  textAlign: TextAlign.end,
                  style: TextStyle(fontWeight: FontWeight.bold, color: warna)),
            ),
          ],
        );
      },
    );
  }
}
