import 'package:flutter_test/flutter_test.dart';
import 'package:sms_forward_pro/main.dart';

void main() {
  testWidgets('App starts and shows dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const SmsForwardProApp());
    await tester.pump();

    expect(find.text('Dashboard'), findsWidgets);
  });
}
