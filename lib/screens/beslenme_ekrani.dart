import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bki_takip/providers/bki_provider.dart';
import 'package:bki_takip/core/tema.dart';

class BeslenmeEkrani extends StatelessWidget {
  const BeslenmeEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BkiProvider>();
    final son = provider.sonOlcum;

    if (son == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Beslenme Rehberi')),
        body: const Center(
          child: Text('Önce bir ölçüm ekleyin.',
              style: TextStyle(color: Colors.grey)),
        ),
      );
    }

    const yas = 30;
    const erkek = true;
    final tdee =
        provider.tdeeHesapla(kilo: son.kilo, boy: son.boy, yas: yas, erkek: erkek);
    final acik = provider.kaloriAcigi(
        boy: son.boy, kilo: son.kilo, yas: yas, erkek: erkek);
    final hedef = tdee - acik;
    final adim = provider.adimOnerisi(acik);

    return Scaffold(
      appBar: AppBar(title: const Text('Beslenme Rehberi')),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            Container(
              color: Colors.white,
              child: const TabBar(
                indicatorColor: AppRenkler.birincil,
                labelColor: AppRenkler.birincil,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(text: 'Kalori Planı'),
                  Tab(text: 'Besin Rehberi'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _KaloriTab(
                      tdee: tdee, hedef: hedef, acik: acik, adim: adim),
                  _BesinTab(acik: acik),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KaloriTab extends StatelessWidget {
  final double tdee, hedef, acik;
  final int adim;

  const _KaloriTab(
      {required this.tdee,
      required this.hedef,
      required this.acik,
      required this.adim});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Özet kartları
          Row(
            children: [
              _KaloriKutu(
                  etiket: 'Günlük ihtiyaç',
                  deger: '${tdee.round()}',
                  birim: 'kcal',
                  renk: Colors.blueGrey),
              const SizedBox(width: 10),
              _KaloriKutu(
                  etiket: 'Hedef alım',
                  deger: '${hedef.round()}',
                  birim: 'kcal',
                  renk: AppRenkler.birincil),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _KaloriKutu(
                  etiket: 'Kalori açığı',
                  deger: '${acik.round()}',
                  birim: 'kcal/gün',
                  renk: Colors.deepOrange),
              const SizedBox(width: 10),
              _KaloriKutu(
                  etiket: 'Adım hedefi',
                  deger: '$adim',
                  birim: 'adım/gün',
                  renk: AppRenkler.birincilKoyu),
            ],
          ),
          const SizedBox(height: 20),

          // Aktivite önerileri
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Aktivite önerileri',
                style:
                    TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 10),
          _AktiviteKutu(
            ikon: Icons.directions_walk,
            baslik: 'Yürüyüş',
            detay: '${(acik / 5).round()} dakika',
            kcal: '${acik.round()} kcal',
          ),
          _AktiviteKutu(
            ikon: Icons.directions_run,
            baslik: 'Koşu (orta tempo)',
            detay: '${(acik / 10).round()} dakika',
            kcal: '${acik.round()} kcal',
          ),
          _AktiviteKutu(
            ikon: Icons.directions_bike,
            baslik: 'Bisiklet',
            detay: '${(acik / 7).round()} dakika',
            kcal: '${acik.round()} kcal',
          ),
        ],
      ),
    );
  }
}

class _KaloriKutu extends StatelessWidget {
  final String etiket, deger, birim;
  final Color renk;

  const _KaloriKutu(
      {required this.etiket,
      required this.deger,
      required this.birim,
      required this.renk});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(etiket,
                style:
                    TextStyle(fontSize: 11, color: Colors.grey.shade500)),
            const SizedBox(height: 4),
            Text(deger,
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: renk)),
            Text(birim,
                style:
                    TextStyle(fontSize: 11, color: Colors.grey.shade400)),
          ],
        ),
      ),
    );
  }
}

class _AktiviteKutu extends StatelessWidget {
  final IconData ikon;
  final String baslik, detay, kcal;

  const _AktiviteKutu(
      {required this.ikon,
      required this.baslik,
      required this.detay,
      required this.kcal});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppRenkler.birincilAcik,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(ikon, color: AppRenkler.birincil),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(baslik,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w500)),
                  Text(detay,
                      style: TextStyle(
                          fontSize: 12, color: Colors.grey.shade500)),
                ],
              ),
            ),
            Text(kcal,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.deepOrange)),
          ],
        ),
      ),
    );
  }
}

class _BesinTab extends StatelessWidget {
  final double acik;
  const _BesinTab({required this.acik});

  @override
  Widget build(BuildContext context) {
    final besinler = AppSabitler.besinKalori;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppRenkler.birincilAcik,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            '${acik.round()} kcal açığınızı kapatmak için aşağıdaki seçeneklerden birini azaltabilirsiniz:',
            style:
                TextStyle(fontSize: 13, color: AppRenkler.birincilKoyu),
          ),
        ),
        const SizedBox(height: 14),
        ...besinler.entries.map((e) {
          final adet = acik / e.value;
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(e.key,
                        style: const TextStyle(fontSize: 13)),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${adet.toStringAsFixed(1)} porsiyon',
                          style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppRenkler.birincil)),
                      Text('${e.value.round()} kcal/porsiyon',
                          style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade400)),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}