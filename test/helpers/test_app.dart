import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/app/localization/locale_cubit.dart';
import 'package:todo_app/app/theme/theme_cubit.dart';
import 'package:todo_app/features/todos/domain/entities/todo.dart';
import 'package:todo_app/features/todos/presentation/bloc/todo_bloc.dart';
import 'package:todo_app/features/todos/presentation/pages/todo_list_page.dart';
import 'package:todo_app/l10n/app_localizations.dart';

import 'fake_todo_repository.dart';
import 'test_storage.dart';

Widget testApp(Widget child) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );
}

Widget todoListPageTestApp({List<Todo> initialTodos = const <Todo>[]}) {
  return MultiBlocProvider(
    providers: [
      BlocProvider<TodoBloc>(
        create: (_) =>
            TodoBloc(FakeTodoRepository(initialTodos))
              ..add(const TodosStarted()),
      ),
      BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(testStorage())),
      BlocProvider<LocaleCubit>(create: (_) => LocaleCubit(testStorage())),
    ],
    child: testApp(const TodoListPage()),
  );
}
