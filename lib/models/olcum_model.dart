import 'package:hive/hive.dart';

part 'olcum_model.g.dart';

@HiveType(typeId: 0)
class OlcumModel extends HiveObject {
  @HiveField(0)
  final double boy; // cm

  @HiveField(1)
  final double kilo; // kg

  @HiveField(2)
  final DateTime tarih;

  @HiveField(3)
  final double bki;

  @HiveField(4)
  final String kategori;

  OlcumModel({
    required this.boy,
    required this.kilo,
    required this.tarih,
    required this.bki,
    required this.kategori,
  });

  /// BKİ = kilo / (boy_metre²)
  static double hesapla(double boy, double kilo) {
    final boyMetre = boy / 100.0;
    return kilo / (boyMetre * boyMetre);
  }

  /// DSÖ sınıflandırması
  static String kategoriAl(double bki) {
    if (bki < 18.5) return 'Zayıf';
    if (bki < 25.0) return 'Normal';
    if (bki < 30.0) return 'Fazla Kilolu';
    if (bki < 35.0) return 'Obez (Sınıf I)';
    return 'Obez (Sınıf II+)';
  }

  /// Fabrika: boy + kilo'dan otomatik hesaplayarak oluştur
  factory OlcumModel.olustur({
    required double boy,
    required double kilo,
    DateTime? tarih,
  }) {
    final bki = hesapla(boy, kilo);
    return OlcumModel(
      boy: boy,
      kilo: kilo,
      tarih: tarih ?? DateTime.now(),
      bki: double.parse(bki.toStringAsFixed(1)),
      kategori: kategoriAl(bki),
    );
  }
}