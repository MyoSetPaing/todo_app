import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app/l10n/app_localizations.dart';

import 'app/localization/locale_cubit.dart';
import 'app/localization/l10n_extensions.dart';
import 'app/theme/app_theme.dart';
import 'app/theme/app_theme_mode.dart';
import 'app/theme/theme_cubit.dart';
import 'core/di/injection_container.dart';
import 'features/todos/presentation/bloc/todo_bloc.dart';
import 'features/todos/presentation/pages/todo_list_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  configureDependencies();

  runApp(DevicePreview(enabled: false, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleCubit>(
          create: (_) => sl<LocaleCubit>()..loadLocale(),
        ),
        BlocProvider<ThemeCubit>(
          create: (_) => sl<ThemeCubit>()..loadThemeMode(),
        ),
        BlocProvider<TodoBloc>(
          create: (_) => sl<TodoBloc>()..add(const TodosStarted()),
        ),
      ],
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          return BlocBuilder<ThemeCubit, AppThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp(
                locale: locale,
                onGenerateTitle: (context) => context.l10n.appName,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: themeMode.themeMode,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: const TodoListPage(),
              );
            },
          );
        },
      ),
    );
  }
}
