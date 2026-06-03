import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/app/localization/locale_cubit.dart';
import 'package:todo_app/app/theme/theme_cubit.dart';
import 'package:todo_app/features/todos/presentation/widgets/todo_app_bar_actions.dart';

import '../../../../helpers/test_app.dart';
import '../../../../helpers/test_storage.dart';

void main() {
  group('TodoAppBarActions', () {
    testWidgets('shows current theme selection in menu', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_testAppBarActions());

      await tester.tap(find.byIcon(Icons.brightness_auto_outlined));
      await tester.pumpAndSettle();

      expect(find.text('System'), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);
    });

    testWidgets('shows current language code and selection in menu', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_testAppBarActions());

      expect(find.text('EN'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.language));
      await tester.pumpAndSettle();

      expect(find.text('English'), findsOneWidget);
      expect(find.text('Myanmar'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);
    });
  });
}

Widget _testAppBarActions() {
  return MultiBlocProvider(
    providers: [
      BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(testStorage())),
      BlocProvider<LocaleCubit>(create: (_) => LocaleCubit(testStorage())),
    ],
    child: testApp(
      Scaffold(appBar: AppBar(actions: const [TodoAppBarActions()])),
    ),
  );
}
