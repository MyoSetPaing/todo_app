import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/localization/l10n_extensions.dart';
import '../../../../core/adaptive/adaptive_alert_dialog.dart';
import '../../../../core/adaptive/adaptive_loading_indicator.dart';
import '../../../../core/responsive/responsive_values.dart';
import '../../../../core/widgets/app_text.dart';
import '../../domain/entities/todo.dart';
import '../bloc/todo_bloc.dart';
import '../widgets/todo_app_bar_actions.dart';
import '../widgets/todo_empty_view.dart';
import '../widgets/todo_form_sheet.dart';
import '../widgets/todo_item.dart';

class TodoListPage extends StatelessWidget {
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePadding = ResponsiveValues.pagePadding(context);
    final contentMaxWidth = ResponsiveValues.contentMaxWidth(context);

    return BlocListener<TodoBloc, TodoState>(
      listenWhen: (previous, current) {
        return previous.errorMessage != current.errorMessage &&
            current.errorMessage != null;
      },
      listener: (context, state) {
        final message = switch (state.errorMessage) {
          TodoErrorMessage.loading => context.l10n.errorLoadingTodos,
          TodoErrorMessage.saving => context.l10n.errorSavingTodo,
          TodoErrorMessage.deleting => context.l10n.errorDeletingTodo,
          null => null,
        };

        if (message != null) {
          final snackBarTextStyle = Theme.of(
            context,
          ).snackBarTheme.contentTextStyle;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: AppText.body(message, style: snackBarTextStyle)),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: AppText.title(context.l10n.todos),
          actions: const [TodoAppBarActions()],
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: EdgeInsets.all(pagePadding),
              child: BlocBuilder<TodoBloc, TodoState>(
                builder: (context, state) {
                  if (state.status == TodoStatus.loading) {
                    return const Center(child: AdaptiveLoadingIndicator());
                  }

                  if (state.todos.isEmpty) {
                    return const TodoEmptyView(icon: Icons.checklist_outlined);
                  }

                  return ListView.builder(
                    itemCount: state.todos.length,
                    itemBuilder: (context, index) {
                      final todo = state.todos[index];

                      return TodoItem(
                        todo: todo,
                        onTap: () => _showTodoForm(context, todo: todo),
                        onToggleCompleted: (_) {
                          context.read<TodoBloc>().add(
                            TodoCompletionToggled(todo),
                          );
                        },
                        onDelete: () => _confirmDelete(context, todo),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showTodoForm(context),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Future<void> _showTodoForm(BuildContext context, {Todo? todo}) async {
    final bloc = context.read<TodoBloc>();
    final savedTodo = await showModalBottomSheet<Todo>(
      context: context,
      isScrollControlled: true,
      builder: (_) => TodoFormSheet(todo: todo),
    );

    if (savedTodo == null) {
      return;
    }

    bloc.add(todo == null ? TodoAdded(savedTodo) : TodoUpdated(savedTodo));
  }

  Future<void> _confirmDelete(BuildContext context, Todo todo) async {
    final bloc = context.read<TodoBloc>();
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AdaptiveAlertDialog(
          title: AppText.title(dialogContext.l10n.confirmDeleteTodo),
          content: AppText.body(dialogContext.l10n.deleteTodoMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: AppText.body(dialogContext.l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: AppText.body(dialogContext.l10n.deleteTodo),
            ),
          ],
        );
      },
    );

    if (shouldDelete ?? false) {
      bloc.add(TodoDeleted(todo.id));
    }
  }
}
