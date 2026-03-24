import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bki_takip/providers/bki_provider.dart';
import 'package:bki_takip/core/tema.dart';

class HesaplaEkrani extends StatefulWidget {
  const HesaplaEkrani({super.key});

  @override
  State<HesaplaEkrani> createState() => _HesaplaEkraniState();
}

class _HesaplaEkraniState extends State<HesaplaEkrani> {
  final _boyCtrl = TextEditingController();
  final _kiloCtrl = TextEditingController();
  final _yasCtrl = TextEditingController();
  bool _erkek = true;
  double? _hesaplananBki;
  String? _kategori;
  bool _kaydedildi = false;

  void _hesapla() {
    final boy = double.tryParse(_boyCtrl.text);
    final kilo = double.tryParse(_kiloCtrl.text);
    if (boy == null || kilo == null || boy <= 0 || kilo <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen geçerli boy ve kilo girin.')),
      );
      return;
    }
    final bki = kilo / ((boy / 100) * (boy / 100));
    setState(() {
      _hesaplananBki = double.parse(bki.toStringAsFixed(1));
      _kategori = _bkiKategori(bki);
      _kaydedildi = false;
    });
  }

  String _bkiKategori(double b) {
    if (b < 18.5) return 'Zayıf';
    if (b < 25) return 'Normal';
    if (b < 30) return 'Fazla Kilolu';
    if (b < 35) return 'Obez (Sınıf I)';
    return 'Obez (Sınıf II+)';
  }

  Future<void> _kaydet() async {
    final boy = double.tryParse(_boyCtrl.text);
    final kilo = double.tryParse(_kiloCtrl.text);
    if (boy == null || kilo == null) return;

    await context.read<BkiProvider>().olcumEkle(boy: boy, kilo: kilo);
    setState(() => _kaydedildi = true);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ölçüm kaydedildi!'),
          backgroundColor: AppRenkler.birincil,
        ),
      );
    }
  }

  @override
  void dispose() {
    _boyCtrl.dispose();
    _kiloCtrl.dispose();
    _yasCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final renk = _kategori != null
        ? AppRenkler.kategoriRenk(_kategori!)
        : AppRenkler.birincil;
    final renkAcik = _kategori != null
        ? AppRenkler.kategoriRenk(_kategori!, acik: true)
        : AppRenkler.birincilAcik;

    return Scaffold(
      appBar: AppBar(title: const Text('BKİ Hesapla')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ── Giriş Formu ───────────────────────────────
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _GirisAlani(
                        label: 'Boy (cm)',
                        ctrl: _boyCtrl,
                        hint: 'örn. 172',
                        ikon: Icons.height),
                    const SizedBox(height: 12),
                    _GirisAlani(
                        label: 'Kilo (kg)',
                        ctrl: _kiloCtrl,
                        hint: 'örn. 70',
                        ikon: Icons.monitor_weight_outlined),
                    const SizedBox(height: 12),
                    _GirisAlani(
                        label: 'Yaş',
                        ctrl: _yasCtrl,
                        hint: 'örn. 30',
                        ikon: Icons.cake_outlined),
                    const SizedBox(height: 14),
                    // Cinsiyet seçimi
                    Row(
                      children: [
                        _CinsiyetButon(
                          etiket: 'Erkek',
                          ikon: Icons.male,
                          secili: _erkek,
                          onTap: () => setState(() => _erkek = true),
                        ),
                        const SizedBox(width: 10),
                        _CinsiyetButon(
                          etiket: 'Kadın',
                          ikon: Icons.female,
                          secili: !_erkek,
                          onTap: () => setState(() => _erkek = false),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _hesapla,
                      icon: const Icon(Icons.calculate),
                      label: const Text('Hesapla'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Sonuç ─────────────────────────────────────
            if (_hesaplananBki != null) ...[
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: renkAcik,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text('BKİ Değeriniz',
                        style: TextStyle(
                            fontSize: 13, color: renk.withOpacity(0.8))),
                    const SizedBox(height: 4),
                    Text(_hesaplananBki!.toStringAsFixed(1),
                        style: TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.w700,
                            color: renk,
                            height: 1.1)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: renk.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(_kategori!,
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: renk)),
                    ),
                    const SizedBox(height: 16),
                    // Kalori bilgisi
                    if (_yasCtrl.text.isNotEmpty) ...[
                      _KaloriBilgisi(
                        boy: double.tryParse(_boyCtrl.text) ?? 0,
                        kilo: double.tryParse(_kiloCtrl.text) ?? 0,
                        yas: int.tryParse(_yasCtrl.text) ?? 30,
                        erkek: _erkek,
                        renk: renk,
                      ),
                      const SizedBox(height: 12),
                    ],
                    // Kaydet butonu
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _kaydedildi ? null : _kaydet,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _kaydedildi
                              ? Colors.grey.shade400
                              : AppRenkler.birincil,
                        ),
                        icon: Icon(
                            _kaydedildi ? Icons.check : Icons.save_outlined),
                        label: Text(
                            _kaydedildi ? 'Kaydedildi' : 'Ölçümü Kaydet'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // İdeal kilo bilgisi
              _IdealKiloBilgisi(
                  boy: double.tryParse(_boyCtrl.text) ?? 0),
            ],
          ],
        ),
      ),
    );
  }
}

class _GirisAlani extends StatelessWidget {
  final String label;
  final TextEditingController ctrl;
  final String hint;
  final IconData ikon;

  const _GirisAlani(
      {required this.label,
      required this.ctrl,
      required this.hint,
      required this.ikon});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(ikon, size: 20),
      ),
    );
  }
}

class _CinsiyetButon extends StatelessWidget {
  final String etiket;
  final IconData ikon;
  final bool secili;
  final VoidCallback onTap;

  const _CinsiyetButon(
      {required this.etiket,
      required this.ikon,
      required this.secili,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: secili ? AppRenkler.birincilAcik : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: secili ? AppRenkler.birincil : Colors.grey.shade300,
              width: secili ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(ikon,
                  color: secili ? AppRenkler.birincil : Colors.grey,
                  size: 20),
              const SizedBox(width: 6),
              Text(etiket,
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: secili ? AppRenkler.birincilKoyu : Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

class _KaloriBilgisi extends StatelessWidget {
  final double boy, kilo;
  final int yas;
  final bool erkek;
  final Color renk;

  const _KaloriBilgisi(
      {required this.boy,
      required this.kilo,
      required this.yas,
      required this.erkek,
      required this.renk});

  @override
  Widget build(BuildContext context) {
    final p = context.read<BkiProvider>();
    final tdee =
        p.tdeeHesapla(kilo: kilo, boy: boy, yas: yas, erkek: erkek);
    final acik = p.kaloriAcigi(boy: boy, kilo: kilo, yas: yas, erkek: erkek);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _KaloriSatir(etiket: 'Günlük ihtiyaç', deger: '${tdee.round()} kcal', renk: renk),
          Container(width: 1, height: 36, color: renk.withOpacity(0.2)),
          _KaloriSatir(etiket: 'Önerilen açık', deger: '${acik.round()} kcal', renk: renk),
        ],
      ),
    );
  }
}

class _KaloriSatir extends StatelessWidget {
  final String etiket, deger;
  final Color renk;
  const _KaloriSatir(
      {required this.etiket, required this.deger, required this.renk});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(deger,
            style: TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600, color: renk)),
        Text(etiket,
            style: TextStyle(fontSize: 11, color: renk.withOpacity(0.7))),
      ],
    );
  }
}

class _IdealKiloBilgisi extends StatelessWidget {
  final double boy;
  const _IdealKiloBilgisi({required this.boy});

  @override
  Widget build(BuildContext context) {
    if (boy <= 0) return const SizedBox();
    final ideal = context.read<BkiProvider>().idealKilo(boy);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.flag, color: AppRenkler.birincil, size: 22),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('İdeal kilo aralığı',
                    style:
                        TextStyle(fontSize: 12, color: Colors.grey)),
                Text(
                  '${(ideal - 2).toStringAsFixed(1)} – ${(ideal + 2).toStringAsFixed(1)} kg',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}