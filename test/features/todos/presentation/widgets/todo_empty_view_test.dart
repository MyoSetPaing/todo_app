import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todos/presentation/widgets/todo_empty_view.dart';

import '../../../../helpers/test_app.dart';

void main() {
  group('TodoEmptyView', () {
    testWidgets('displays empty message', (WidgetTester tester) async {
      await tester.pumpWidget(testApp(const Scaffold(body: TodoEmptyView())));

      expect(find.text('No todos yet'), findsOneWidget);
    });

    testWidgets('displays icon', (WidgetTester tester) async {
      await tester.pumpWidget(
        testApp(
          const Scaffold(body: TodoEmptyView(icon: Icons.checklist_outlined)),
        ),
      );

      expect(find.text('No todos yet'), findsOneWidget);
      expect(find.byIcon(Icons.checklist_outlined), findsOneWidget);
    });
  });
}
