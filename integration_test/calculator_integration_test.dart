// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai39d/main.dart';
import 'package:integration_test/integration_test.dart';

import '../lib/view/calculator_screen.dart';

void main() {
  group("calculator screen test", () {
    testWidgets('GIVEN calculator screen '
        'WHEN user enters two number and click on add '
        'THEN the result is displayed', (WidgetTester tester) async {

      IntegrationTestWidgetsFlutterBinding.ensureInitialized();

      await tester.pumpWidget(MaterialApp(home: CalculatorScreen(),));


      await tester.enterText(find.byKey(Key("num1")),"10");
      await Future.delayed(Duration(seconds: 2));
      await tester.enterText(find.byKey(Key("num2")),"20");
      await Future.delayed(Duration(seconds: 2));
      await tester.tap(find.byKey(Key("btnAdd")));
      await tester.pump();


      expect(find.text('sum is 30'), findsOneWidget);
    });
  });
}
