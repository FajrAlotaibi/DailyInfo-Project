import 'package:flutter_test/flutter_test.dart';
import 'package:firsttask/main.dart';

void main() {
  testWidgets('DailyInfo home page appears', (tester) async {
    await tester.pumpWidget(const DailyInfoApp());

    expect(find.text('DailyInfo'), findsOneWidget);
    expect(find.text('وسّع معرفتك كل يوم'), findsOneWidget);
    expect(find.text('استكشف معلومة اليوم'), findsOneWidget);
  });
}
