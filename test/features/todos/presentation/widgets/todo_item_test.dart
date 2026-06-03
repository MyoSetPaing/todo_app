import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todos/presentation/widgets/todo_item.dart';

import '../../../../helpers/fake_todo_repository.dart';
import '../../../../helpers/test_app.dart';

void main() {
  group('TodoItem', () {
    testWidgets('shows title, description, and checkbox', (
      WidgetTester tester,
    ) async {
      final todo = testTodo(
        id: '1',
        title: 'Write tests',
        description: 'Cover core UI flows',
      );

      await tester.pumpWidget(
        testApp(
          Scaffold(
            body: TodoItem(
              todo: todo,
              onTap: () {},
              onToggleCompleted: (_) {},
              onDelete: () {},
            ),
          ),
        ),
      );

      expect(find.text('Write tests'), findsOneWidget);
      expect(find.text('Cover core UI flows'), findsOneWidget);
      expect(find.byType(Checkbox), findsOneWidget);
    });
  });
}
