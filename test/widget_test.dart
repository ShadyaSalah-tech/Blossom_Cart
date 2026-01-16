import 'package:flutter_test/flutter_test.dart';
import 'package:cart_page/main.dart'; 

void main() {
  testWidgets('Cart page smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Wait for fonts or animations if needed, but usually pumpWidget is enough for static text.
    await tester.pumpAndSettle();

    // Verify that our title is present.
    expect(find.text('My Cart'), findsOneWidget);
    // Verify Check Out button
    expect(find.text('Check Out'), findsOneWidget);
  });
}
