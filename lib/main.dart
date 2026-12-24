import 'package:flutter/material.dart';
import 'ui/kategori/kategori_screen.dart';

void main() => runApp(const NusaKuisApp());

class NusaKuisApp extends StatelessWidget {
  const NusaKuisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKuis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF3949AB),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F4FB),
        appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true),
      ),
      home: const KategoriScreen(),
    );
  }
}
