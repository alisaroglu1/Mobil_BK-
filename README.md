# BKİ Takip Uygulaması

Flutter ile geliştirilmiş BKİ (Beden Kitle Endeksi) takip ve sağlıklı yaşam uygulaması.

## Özellikler

- BKİ hesaplama (DSÖ sınıflandırması)
- Yerel veritabanına ölçüm kaydı (Hive)
- fl_chart ile BKİ değişim grafiği
- Harris-Benedict formülü ile kalori hesabı
- Aktivite ve adım hedefi önerisi
- Besin rehberi (kalori-porsiyon dönüşümü)

## Kurulum

### 1. Bağımlılıkları yükle
```bash
flutter pub get
```

### 2. Hive kod üretimi (ilk kurulumda bir kez)
```bash
dart run build_runner build --delete-conflicting-outputs
```

> Not: `lib/models/olcum_model.g.dart` dosyası repoya hazır eklenmiştir.
> Modeli değiştirirseniz yukarıdaki komutu tekrar çalıştırın.

### 3. Çalıştır
```bash
flutter run
```

## Klasör Yapısı

```
lib/
├── main.dart                    # Uygulama giriş noktası
├── core/
│   └── tema.dart                # Renkler, tema, sabitler
├── models/
│   ├── olcum_model.dart         # Hive data modeli
│   └── olcum_model.g.dart       # Üretilmiş Hive adapter
├── providers/
│   └── bki_provider.dart        # Provider – state + iş mantığı
└── screens/
    ├── ana_ekran.dart           # BottomNavigationBar host
    ├── anasayfa_ekrani.dart     # Ana sayfa (özet + grafik)
    ├── hesapla_ekrani.dart      # BKİ hesaplama formu
    ├── beslenme_ekrani.dart     # Kalori planı + besin rehberi
    └── gecmis_ekrani.dart       # Geçmiş ölçümler + LineChart
```

## Kullanılan Paketler

| Paket | Versiyon | Amaç |
|---|---|---|
| provider | ^6.1.1 | State management |
| hive | ^2.2.3 | Yerel veritabanı |
| hive_flutter | ^1.1.0 | Flutter Hive entegrasyonu |
| fl_chart | ^0.68.0 | BKİ çizgi grafiği |
| intl | ^0.19.0 | Tarih formatlama |

## Sonraki Adımlar

- [ ] Kullanıcı profili (yaş, cinsiyet kalıcı kaydı)
- [ ] Bildirimler (günlük ölçüm hatırlatıcısı)
- [ ] Karanlık mod desteği
- [ ] CSV dışa aktarma
- [ ] Hedef BKİ belirleme ekranı