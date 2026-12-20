import 'package:flutter_test/flutter_test.dart';
import 'package:eletti_app/main.dart';

void main() {
  testWidgets('ELETTI app boots', (WidgetTester tester) async {
    await tester.pumpWidget(const ElettiApp());
    expect(find.text('BRAND NEW'), findsOneWidget);
  });
}
