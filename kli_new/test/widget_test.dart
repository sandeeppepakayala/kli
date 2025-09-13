import 'package:flutter_test/flutter_test.dart';
import 'package:kli_new/main.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('App loads HomeScreen', (WidgetTester tester) async {
    // Load the KliApp
    await tester.pumpWidget(const KliApp());

    // Verify if HomeScreen title exists
    expect(find.text('Kli Feed'), findsOneWidget);
  });
}
