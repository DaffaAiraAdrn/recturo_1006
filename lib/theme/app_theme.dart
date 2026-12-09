import 'package:flutter/material.dart';

/// Tema Recturo. Nilai mengikuti docs/brand-guidelines.md.
class AppTheme {
  AppTheme._();

  // ---- Warna merek ----
  static const Color purple = Color(0xFF2E1053); // primer (Ink Purple)
  static const Color violet = Color(0xFF6D28D9); // aksen
  static const String font = 'PlusJakartaSans';

  static ThemeData get light => _build(
    ColorScheme.fromSeed(
      seedColor: purple,
      primary: purple,
      secondary: violet,
      surface: Colors.white,
      onSurface: const Color(0xFF1C1A22),
      onSurfaceVariant: const Color(0xFF6B6780),
      outlineVariant: const Color(0xFFE6E3EE),
      error: const Color(0xFFD14343),
    ),
    background: const Color(0xFFF7F7FA),
  );

  static ThemeData get dark => _build(
    ColorScheme.fromSeed(
      seedColor: purple,
      brightness: Brightness.dark,
      primary: const Color(0xFFC4B5FD),
      secondary: const Color(0xFFC4B5FD),
      surface: const Color(0xFF1C1A22),
      onSurface: const Color(0xFFEDEBF2),
      onSurfaceVariant: const Color(0xFFA9A4B8),
      outlineVariant: const Color(0xFF2E2A38),
      error: const Color(0xFFF08080),
    ),
    background: const Color(0xFF121016),
  );

  /// Satu resep untuk dua mode, agar terang dan gelap selalu konsisten.
  static ThemeData _build(ColorScheme colors, {required Color background}) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colors,
      fontFamily: font,
      scaffoldBackgroundColor: background,
    );
    final text = base.textTheme;

    return base.copyWith(
      // ---- Huruf ----
      textTheme: text.copyWith(
        headlineSmall: text.headlineSmall?.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: text.titleLarge?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: text.titleMedium?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: text.bodyLarge?.copyWith(fontSize: 15, height: 1.5),
        bodyMedium: text.bodyMedium?.copyWith(fontSize: 14),
        bodySmall: text.bodySmall?.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: colors.onSurfaceVariant,
        ),
        labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),

      // ---- AppBar: tetap ungu merek di kedua mode ----
      appBarTheme: const AppBarTheme(
        backgroundColor: purple,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: font,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),

      // ---- Kartu: datar, sudut 16, tepi tipis ----
      cardTheme: CardThemeData(
        elevation: 0,
        color: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colors.outlineVariant),
        ),
      ),

      // ---- Tombol: tinggi 52, sudut 12 ----
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: font,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          side: BorderSide(color: colors.outlineVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: font,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ---- Isian teks (dipakai Login/Registrasi) ----
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
      ),

      // ---- Chip topik: kapsul ----
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: BorderSide(color: colors.outlineVariant),
        backgroundColor: colors.surface,
        selectedColor: colors.secondary.withValues(alpha: 0.15),
        // Warna teks wajib ditulis: tanpa color, label chip tidak mendapat
        // warna dari tema dan tampil putih di mode terang.
        labelStyle: TextStyle(
          fontFamily: font,
          fontWeight: FontWeight.w600,
          color: colors.onSurface,
        ),
        showCheckmark: false,
      ),

      // ---- Navigasi bawah ----
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colors.secondary.withValues(alpha: 0.15),
        labelTextStyle: const WidgetStatePropertyAll(
          TextStyle(
            fontFamily: font,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ---- Lain-lain ----
      dividerTheme: DividerThemeData(color: colors.outlineVariant, space: 1),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
