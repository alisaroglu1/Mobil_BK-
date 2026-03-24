import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:bki_takip/providers/bki_provider.dart';
import 'package:bki_takip/core/tema.dart';

class AnasayfaEkrani extends StatelessWidget {
  const AnasayfaEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BkiProvider>();
    final son = provider.sonOlcum;

    return Scaffold(
      appBar: AppBar(
        title: const Text('BKI Takip'),
      ),
      body: son == null ? _bosEkran(context) : _doluEkran(context, provider),
    );
  }

  Widget _bosEkran(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.monitor_weight_outlined, size: 72, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text('Henuz olcum yok', style: TextStyle(fontSize: 18, color: Colors.grey.shade500)),
          const SizedBox(height: 8),
          Text('Ilk olcumunuzu eklemek icin Hesapla sekmesine gidin.',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade400), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _doluEkran(BuildContext context, BkiProvider provider) {
    final son = provider.sonOlcum!;
    final renk = AppRenkler.kategoriRenk(son.kategori);
    final renkAcik = AppRenkler.kategoriRenk(son.kategori, acik: true);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: renkAcik, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('BKI Degeriniz', style: TextStyle(fontSize: 13, color: renk.withOpacity(0.8))),
                const SizedBox(height: 4),
                Text(son.bki.toStringAsFixed(1),
                    style: TextStyle(fontSize: 52, fontWeight: FontWeight.w700, color: renk, height: 1)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(color: renk.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                  child: Text(son.kategori,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: renk)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Icon(Icons.flag, color: AppRenkler.birincil, size: 22),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Toplam olcum', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('\ olcum kayitli',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                        color: AppRenkler.birincilAcik, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.directions_walk, color: AppRenkler.birincil),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Gunluk adim hedefi', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                        Text(
                          '\ adim / gun',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
