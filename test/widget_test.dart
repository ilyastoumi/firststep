import 'package:flutter_test/flutter_test.dart';
import 'package:firststep/main.dart';

void main() {
  testWidgets('FirstStep démarre', (WidgetTester tester) async {
    await tester.pumpWidget(const FirstStepApp());
    expect(find.text('FirstStep'), findsWidgets);
  });
}
