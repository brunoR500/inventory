// Widget smoke test for a screen that does not depend on Firebase.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:inventory/screens/about_screen.dart';

void main() {
  testWidgets('AboutScreen renders its title and back button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AboutScreen()));

    // "About" appears in both the AppBar title and the body.
    expect(find.text('About'), findsWidgets);

    // The back button is present in the AppBar.
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
  });
}
