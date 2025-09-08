// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:test_qr/main.dart';

void main() {
  testWidgets('VietQR Demo app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const VietQRDemoApp());

    // Verify that our product list screen loads
    expect(find.text('Danh sách sản phẩm'), findsOneWidget);

    // Verify that we have products displayed
    expect(find.text('Cà phê Espresso'), findsOneWidget);
    expect(find.text('Bánh mì thịt nướng'), findsOneWidget);
  });
}
