// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:my_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Exam list displays title and badge', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Распоред за испити - 231052'), findsOneWidget);
    expect(find.text('Вкупно испити: 12'), findsOneWidget);
  });

  testWidgets('Tapping an exam opens details', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Мобилни информациски системи').first);
    await tester.pumpAndSettle();

    expect(find.text('Детали за испит'), findsOneWidget);
    expect(find.text('Мобилни информациски системи'), findsOneWidget);
    expect(find.text('Простории'), findsOneWidget);
  });
}
