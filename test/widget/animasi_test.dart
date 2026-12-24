import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kuis/main.dart';

Color _warna(WidgetTester t, int i) {
  final box = t.widget<DecoratedBox>(find
      .descendant(
          of: find.byKey(const Key('pilihan_container')).at(i),
          matching: find.byType(DecoratedBox))
      .first);
  return (box.decoration as BoxDecoration).color!;
}

Future<void> _bukaKuis(WidgetTester tester) async {
  await tester.pumpWidget(const NusaKuisApp());
  await tester.tap(find.byKey(const Key('kategori_Fakultas')));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

void main() {
  testWidgets('warna jawaban berubah di tengah animasi', (tester) async {
    await _bukaKuis(tester);
    expect(_warna(tester, 1), Colors.white);
    await tester.tap(find.text('Sukabumi'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200)); // tengah animasi
    final tengah = _warna(tester, 1);
    expect(tengah, isNot(Colors.white));
    expect(tengah, isNot(Colors.green.shade500));
    await tester.pump(const Duration(milliseconds: 300));
    expect(_warna(tester, 1), Colors.green.shade500);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('bar waktu berkurang dan berhenti saat menjawab', (tester) async {
    await _bukaKuis(tester);
    double nilai() => tester
        .widget<LinearProgressIndicator>(find.byKey(const Key('bar_waktu')))
        .value!;
    await tester.pump(const Duration(seconds: 5));
    expect(nilai(), lessThan(0.8));
    expect(nilai(), greaterThan(0.5));
    await tester.tap(find.text('Sukabumi'));
    await tester.pump();
    final beku = nilai();
    await tester.pump(const Duration(milliseconds: 500));
    expect(nilai(), beku);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('skor akhir menghitung naik dari 0', (tester) async {
    await _bukaKuis(tester);
    for (var i = 0; i < 3; i++) {
      final benar = ['Sukabumi', 'Fakultas Teknik, Komputer, dan Desain', 'Sistem Informasi'][i];
      await tester.tap(find.text(benar));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1300));
    }
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 600));
    final tengah = int.parse(
        (tester.widget<Text>(find.byKey(const Key('skor_akhir'))).data)!);
    expect(tengah, inInclusiveRange(1, 29));
    await tester.pumpAndSettle();
    expect(find.text('30'), findsOneWidget);
  });
}


