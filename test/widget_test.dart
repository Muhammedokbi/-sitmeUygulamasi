import 'package:flutter_test/flutter_test.dart';
import 'package:hear_assist/app/app.dart';

void main() {
  testWidgets('HearAssist ana ekranı ve sekmeleri açılır', (tester) async {
    await tester.pumpWidget(const HearAssistApp());

    expect(find.text('HearAssist'), findsOneWidget);
    expect(find.text('BAŞLAT'), findsOneWidget);

    await tester.tap(find.text('Kalibrasyon'));
    await tester.pumpAndSettle();
    expect(find.text('Kişisel tercih'), findsOneWidget);

    await tester.tap(find.text('Ayarlar'));
    await tester.pumpAndSettle();
    expect(find.text('Ses desteği tercihleri'), findsOneWidget);
  });
}
