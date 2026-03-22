import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fitness_app/main.dart';

void main() {
  testWidgets('Sign In screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const FitnessApp());
    await tester.pump();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);
  });

  testWidgets('Sign In screen has email and password fields',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FitnessApp());
    await tester.pump();

    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
