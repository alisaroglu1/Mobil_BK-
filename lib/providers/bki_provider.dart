import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:bki_takip/models/olcum_model.dart';

class BkiProvider extends ChangeNotifier {
  static const String _boxAdi = 'olcumler';

  late Box<OlcumModel> _box;
  bool _hazir = false;

  // ── Getters ──────────────────────────────────────────────
  bool get hazir => _hazir;

  List<OlcumModel> get olcumler =>
      _box.values.toList()..sort((a, b) => a.tarih.compareTo(b.tarih));

  OlcumModel? get sonOlcum => olcumler.isEmpty ? null : olcumler.last;

  double? get sonBki => sonOlcum?.bki;

  // ── Init ──────────────────────────────────────────────────
  Future<void> baslat() async {
    await Hive.initFlutter();
    Hive.registerAdapter(OlcumModelAdapter());
    _box = await Hive.openBox<OlcumModel>(_boxAdi);
    _hazir = true;
    notifyListeners();
  }

  // ── CRUD ─────────────────────────────────────────────────
  Future<void> olcumEkle({required double boy, required double kilo}) async {
    final yeni = OlcumModel.olustur(boy: boy, kilo: kilo);
    await _box.add(yeni);
    notifyListeners();
  }

  Future<void> olcumSil(int index) async {
    await _box.deleteAt(index);
    notifyListeners();
  }

  Future<void> tumunuSil() async {
    await _box.clear();
    notifyListeners();
  }

  // ── Kalori & Aktivite Hesapları ───────────────────────────

  /// Harris-Benedict BMR (bazal metabolizma)
  double bmrHesapla({
    required double kilo,
    required double boy,
    required int yas,
    required bool erkek,
  }) {
    if (erkek) {
      return 88.4 + (13.4 * kilo) + (4.8 * boy) - (5.7 * yas);
    } else {
      return 447.6 + (9.2 * kilo) + (3.1 * boy) - (4.3 * yas);
    }
  }

  /// TDEE: Günlük toplam enerji harcaması (sedanter × 1.4)
  double tdeeHesapla({
    required double kilo,
    required double boy,
    required int yas,
    required bool erkek,
    double aktiviteCarpani = 1.4,
  }) {
    return bmrHesapla(kilo: kilo, boy: boy, yas: yas, erkek: erkek) *
        aktiviteCarpani;
  }

  /// Hedef BKİ 22.5 için ideal kilo
  double idealKilo(double boy) {
    final boyMetre = boy / 100.0;
    return 22.5 * boyMetre * boyMetre;
  }

  /// Günlük kalori açığı (hedef BKİ'ye göre)
  double kaloriAcigi({
    required double boy,
    required double kilo,
    required int yas,
    required bool erkek,
  }) {
    final hedef = idealKilo(boy);
    final fark = kilo - hedef;
    if (fark <= 0) return 0; // Zaten normal veya altında
    // 0.5 kg/hafta hedefi = ~500 kcal/gün açık, max 700 ile sınırla
    return fark > 5 ? 500.0 : (fark * 100).clamp(100, 700);
  }

  /// Adım önerisi: 1 adım ≈ 0.04 kcal (70 kg ortalama)
  int adimOnerisi(double kaloriAcik) {
    if (kaloriAcik <= 0) return 7000;
    return ((kaloriAcik / 0.04)).round().clamp(5000, 15000);
  }

  // ── Grafik Verisi ─────────────────────────────────────────
  /// Son N ölçümün BKİ listesi (grafik için)
  List<double> sonNBki(int n) =>
      olcumler.reversed.take(n).toList().reversed.map((o) => o.bki).toList();
}