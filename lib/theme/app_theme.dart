import 'package:flutter/material.dart';

/// Warna dan tema Recturo dikumpulkan di satu tempat
/// agar mudah diganti tanpa menyentuh setiap halaman.
class AppTheme {
  AppTheme._(); // tidak perlu dibuat objeknya

  static const Color purple = Color(0xFF2E1053); // ungu gelap (warna utama)

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: purple, primary: purple),
    scaffoldBackgroundColor: const Color(0xFFF7F7FA),
    appBarTheme: const AppBarTheme(
      backgroundColor: purple,
      foregroundColor: Colors.white, // teks dan ikon AppBar putih
      surfaceTintColor: Colors.transparent, // warna tidak berubah saat digulir
    ),
  );
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: purple,
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: purple,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
    ),
  );
}
