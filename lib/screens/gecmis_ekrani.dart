import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:bki_takip/providers/bki_provider.dart';
import 'package:bki_takip/core/tema.dart';

class GecmisEkrani extends StatelessWidget {
  const GecmisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BkiProvider>();
    final olcumler = provider.olcumler;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Geçmiş'),
        actions: [
          if (olcumler.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              tooltip: 'Tümünü sil',
              onPressed: () => _silOnay(context, provider),
            ),
        ],
      ),
      body: olcumler.isEmpty
          ? const Center(
              child: Text('Henüz ölçüm yok.',
                  style: TextStyle(color: Colors.grey)))
          : Column(
              children: [
                // ── Grafik ──────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 16, 20, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('BKİ Değişimi',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 180,
                            child: _BkiGrafik(olcumler: olcumler),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // ── Liste ──────────────────────────────────
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: olcumler.length,
                    itemBuilder: (ctx, i) {
                      final o = olcumler[olcumler.length - 1 - i];
                      final renk =
                          AppRenkler.kategoriRenk(o.kategori);
                      final renkAcik =
                          AppRenkler.kategoriRenk(o.kategori, acik: true);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: renkAcik,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    o.bki.toStringAsFixed(1),
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: renk),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(o.kategori,
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: renk)),
                                    Text(
                                      '${o.boy.toStringAsFixed(0)} cm · ${o.kilo.toStringAsFixed(1)} kg',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade500),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                DateFormat('d/M\nHH:mm')
                                .format(o.tarih),
                                    
                                style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey.shade400),
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> _silOnay(
      BuildContext context, BkiProvider provider) async {
    final onay = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tüm ölçümleri sil'),
        content:
            const Text('Tüm geçmiş ölçümler kalıcı olarak silinecek.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('İptal')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              style:
                  TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Sil')),
        ],
      ),
    );
    if (onay == true) await provider.tumunuSil();
  }
}

class _BkiGrafik extends StatelessWidget {
  final List olcumler;
  const _BkiGrafik({required this.olcumler});

  @override
  Widget build(BuildContext context) {
    initializeDateFormatting('tr');
    final spots = olcumler
        .asMap()
        .entries
        .map((e) => FlSpot(e.key.toDouble(), (e.value.bki as double)))
        .toList();

    final minY =
        (spots.map((s) => s.y).reduce((a, b) => a < b ? a : b) - 1)
            .clamp(10.0, 40.0);
    final maxY =
        (spots.map((s) => s.y).reduce((a, b) => a > b ? a : b) + 1)
            .clamp(15.0, 50.0);

    return LineChart(
      LineChartData(
        minY: minY,
        maxY: maxY,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (v) => FlLine(
            color: Colors.grey.shade200,
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              getTitlesWidget: (v, _) => Text(v.toStringAsFixed(0),
                  style: TextStyle(
                      fontSize: 10, color: Colors.grey.shade400)),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: spots.length > 1,
              interval: (spots.length / 4).ceilToDouble(),
              getTitlesWidget: (v, _) {
                final idx = v.toInt();
                if (idx >= olcumler.length) return const SizedBox();
                final tarih = olcumler[idx].tarih as DateTime;
                return Text(
                  DateFormat('d/M').format(tarih),
                  style: TextStyle(
                      fontSize: 9, color: Colors.grey.shade400),
                );
              },
            ),
          ),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        // Hedef aralık çizgisi
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
                y: 18.5,
                color: Colors.green.shade300,
                strokeWidth: 1,
                dashArray: [4, 4]),
            HorizontalLine(
                y: 25.0,
                color: Colors.orange.shade300,
                strokeWidth: 1,
                dashArray: [4, 4]),
          ],
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: AppRenkler.birincil,
            barWidth: 2.5,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, _, __, ___) => FlDotCirclePainter(
                radius: 4,
                color: AppRenkler.birincil,
                strokeWidth: 2,
                strokeColor: Colors.white,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              color: AppRenkler.birincil.withOpacity(0.08),
            ),
          ),
        ],
      ),
    );
  }
}