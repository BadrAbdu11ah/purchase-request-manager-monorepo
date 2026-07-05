import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchase_request_manager/features/auth/splash/view/splash_view.dart';

void main() {
  testWidgets('Splash screen renders app title', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashView()));

    expect(find.text('Purchase Request Manager'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_cart_checkout), findsOneWidget);
  });
}
