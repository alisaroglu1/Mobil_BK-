import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:bki_takip/core/tema.dart';
import 'package:bki_takip/providers/bki_provider.dart';
import 'package:bki_takip/screens/ana_ekran.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('tr', null);
  runApp(const BkiApp());
}

class BkiApp extends StatelessWidget {
  const BkiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BkiProvider()..baslat(),
      child: MaterialApp(
        title: 'BKI Takip',
        debugShowCheckedModeBanner: false,
        theme: AppTema.tema,
        home: AnaEkran(),
      ),
    );
  }
}