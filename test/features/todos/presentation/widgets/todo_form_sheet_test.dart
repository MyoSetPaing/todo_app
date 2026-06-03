import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todos/domain/entities/todo.dart';
import 'package:todo_app/features/todos/presentation/widgets/todo_form_sheet.dart';

import '../../../../helpers/fake_todo_repository.dart';
import '../../../../helpers/test_app.dart';

void main() {
  group('TodoFormSheet', () {
    testWidgets('shows add form fields and actions', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(testApp(const Scaffold(body: TodoFormSheet())));

      expect(find.text('Add Todo'), findsOneWidget);
      expect(find.text('Title'), findsOneWidget);
      expect(find.text('Description'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('shows validation error when title is empty', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(testApp(const Scaffold(body: TodoFormSheet())));

      await tester.tap(find.text('Save'));
      await tester.pump();

      expect(find.text('Title is required'), findsOneWidget);
    });

    testWidgets('returns Todo when title and description are entered', (
      WidgetTester tester,
    ) async {
      Todo? savedTodo;

      await tester.pumpWidget(
        testApp(
          _TodoFormHost(
            onSaved: (todo) {
              savedTodo = todo;
            },
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).first, 'Buy tea');
      await tester.enterText(find.byType(TextFormField).last, 'Green tea');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(savedTodo, isNotNull);
      expect(savedTodo!.title, 'Buy tea');
      expect(savedTodo!.description, 'Green tea');
    });

    testWidgets('pre-fills existing todo and preserves completion on save', (
      WidgetTester tester,
    ) async {
      final existingTodo = testTodo(
        id: '1',
        title: 'Old title',
        description: 'Old description',
        isCompleted: true,
      );
      Todo? savedTodo;

      await tester.pumpWidget(
        testApp(
          _TodoFormHost(
            todo: existingTodo,
            onSaved: (todo) {
              savedTodo = todo;
            },
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Edit Todo'), findsOneWidget);
      expect(find.text('Old title'), findsOneWidget);
      expect(find.text('Old description'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, 'New title');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(savedTodo, isNotNull);
      expect(savedTodo!.id, existingTodo.id);
      expect(savedTodo!.title, 'New title');
      expect(savedTodo!.isCompleted, isTrue);
      expect(savedTodo!.createdAt, existingTodo.createdAt);
    });
  });
}

class _TodoFormHost extends StatelessWidget {
  const _TodoFormHost({required this.onSaved, this.todo});

  final ValueChanged<Todo> onSaved;
  final Todo? todo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final todo = await showModalBottomSheet<Todo>(
              context: context,
              isScrollControlled: true,
              builder: (_) => TodoFormSheet(todo: this.todo),
            );

            if (todo != null) {
              onSaved(todo);
            }
          },
          child: const Text('Open'),
        ),
      ),
    );
  }
}
