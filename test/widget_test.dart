import 'package:flex35/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Flex35 welcome screen displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const Flex35App());

    expect(find.text('Welcome to Flex35'), findsOneWidget);
    expect(find.text('Flex35'), findsWidgets);
  });
}
