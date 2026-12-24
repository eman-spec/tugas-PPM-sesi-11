import 'package:flutter/material.dart';

class BarWaktu extends StatelessWidget {
  final Animation<double> animasi; // 0 -> 1 selama 15 detik
  const BarWaktu({super.key, required this.animasi});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animasi,
      builder: (context, _) {
        final sisa = 1 - animasi.value;
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            key: const Key('bar_waktu'),
            value: sisa,
            minHeight: 12,
            color: Color.lerp(Colors.red, Colors.green, sisa),
            backgroundColor: Colors.grey.shade300,
          ),
        );
      },
    );
  }
}
