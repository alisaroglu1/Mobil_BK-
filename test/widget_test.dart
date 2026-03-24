import 'package:flutter_test/flutter_test.dart';
import 'package:bki_takip/main.dart';

void main() {
  testWidgets('Smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BkiApp());
    expect(find.byType(BkiApp), findsOneWidget);
  });
}