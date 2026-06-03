import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_todo_repository.dart';
import '../../../../helpers/test_app.dart';

void main() {
  group('TodoListPage', () {
    testWidgets('shows empty state', (WidgetTester tester) async {
      await tester.pumpWidget(todoListPageTestApp());
      await tester.pump();

      expect(find.text('No todos yet'), findsOneWidget);
    });

    testWidgets('shows todo list', (WidgetTester tester) async {
      final todo = testTodo(
        id: '1',
        title: 'Buy milk',
        description: 'Get oat milk',
      );

      await tester.pumpWidget(todoListPageTestApp(initialTodos: [todo]));
      await tester.pump();

      expect(find.text('Buy milk'), findsOneWidget);
      expect(find.text('Get oat milk'), findsOneWidget);
    });

    testWidgets('shows add button', (WidgetTester tester) async {
      await tester.pumpWidget(todoListPageTestApp());
      await tester.pump();

      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('adds todo from form', (WidgetTester tester) async {
      await tester.pumpWidget(todoListPageTestApp());
      await tester.pump();

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.text('Add Todo'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, 'Buy coffee');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Buy coffee'), findsOneWidget);
    });
  });
}
