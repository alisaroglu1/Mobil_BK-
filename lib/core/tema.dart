import 'package:flutter/material.dart';

// ── Renkler ───────────────────────────────────────────────────────────────────
class AppRenkler {
  AppRenkler._();

  static const Color birincil = Color(0xFF1D9E75);
  static const Color birincilAcik = Color(0xFFE1F5EE);
  static const Color birincilKoyu = Color(0xFF0F6E56);

  static const Color zayif = Color(0xFF378ADD);
  static const Color zayifAcik = Color(0xFFE6F1FB);

  static const Color normal = Color(0xFF3B6D11);
  static const Color normalAcik = Color(0xFFEAF3DE);

  static const Color fazlaKilolu = Color(0xFFBA7517);
  static const Color fazlaKiloAcik = Color(0xFFFAEEDA);

  static const Color obez = Color(0xFFA32D2D);
  static const Color obezAcik = Color(0xFFFCEBEB);

  static Color kategoriRenk(String kategori, {bool acik = false}) {
    switch (kategori) {
      case 'Zayıf':
        return acik ? zayifAcik : zayif;
      case 'Normal':
        return acik ? normalAcik : normal;
      case 'Fazla Kilolu':
        return acik ? fazlaKiloAcik : fazlaKilolu;
      default:
        return acik ? obezAcik : obez;
    }
  }
}

// ── Tema ──────────────────────────────────────────────────────────────────────
class AppTema {
  AppTema._();

  static ThemeData get tema => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppRenkler.birincil,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1A1A1A),
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppRenkler.birincil, width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppRenkler.birincil,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: AppRenkler.birincil,
          unselectedItemColor: Color(0xFF9E9E9E),
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
        ),
      );
}

// ── Sabitler ──────────────────────────────────────────────────────────────────
class AppSabitler {
  AppSabitler._();

  static const double hedefBkiMin = 18.5;
  static const double hedefBkiMax = 24.9;
  static const double hedefBkiIdeal = 22.5;

  // Besin kalori değerleri (kcal/porsiyon)
  static const Map<String, double> besinKalori = {
    'Ekmek (tam buğday, 1 dilim)': 80,
    'Yumurta (haşlanmış, 1 adet)': 70,
    'Pilav (pişmiş, 1 kase ~150g)': 195,
    'Süt (yarım yağlı, 1 bardak)': 100,
    'Tavuk göğsü (ızgara, 100g)': 165,
    'Elma (1 orta boy)': 95,
    'Yoğurt (sade, 150g)': 90,
    'Mercimek çorbası (1 kase)': 130,
  };
}