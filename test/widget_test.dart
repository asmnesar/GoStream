import 'package:flutter_test/flutter_test.dart';
import 'package:gostream/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GoStreamApp());

    // Verify login page elements are present
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
