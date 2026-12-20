import 'package:flutter_test/flutter_test.dart';
import 'package:smart_parking/main.dart';

void main() {
  testWidgets('Smart Parking uygulaması açılıyor', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartParkingApp());

    // Uygulamanın temel yapısının oluşturulduğunu kontrol et.
    expect(find.byType(SmartParkingApp), findsOneWidget);
  });
}