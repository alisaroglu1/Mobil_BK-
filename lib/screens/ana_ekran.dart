import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bki_takip/providers/bki_provider.dart';
import 'package:bki_takip/screens/anasayfa_ekrani.dart';
import 'package:bki_takip/screens/hesapla_ekrani.dart';
import 'package:bki_takip/screens/beslenme_ekrani.dart';
import 'package:bki_takip/screens/gecmis_ekrani.dart';

class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  int _secilenIndex = 0;

  final List<Widget> _ekranlar = const [
    AnasayfaEkrani(),
    HesaplaEkrani(),
    BeslenmeEkrani(),
    GecmisEkrani(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BkiProvider>();

    if (!provider.hazir) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _secilenIndex,
        children: _ekranlar,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _secilenIndex,
        onTap: (i) => setState(() => _secilenIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            activeIcon: Icon(Icons.calculate),
            label: 'Hesapla',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu_outlined),
            activeIcon: Icon(Icons.restaurant_menu),
            label: 'Beslenme',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'Geçmiş',
          ),
        ],
      ),
    );
  }
}