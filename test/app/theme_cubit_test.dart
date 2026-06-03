import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/app/theme/app_theme_mode.dart';
import 'package:todo_app/app/theme/theme_cubit.dart';
import 'package:todo_app/core/storage/encrypted_hive_storage.dart';

import '../helpers/test_storage.dart';

void main() {
  late TestHiveHost hiveHost;
  late ThemeCubit cubit;

  setUpAll(() {
    hiveHost = TestHiveHost.init('theme_cubit_test');
  });

  setUp(() {
    cubit = ThemeCubit(testStorage());
  });

  tearDown(() async {
    await cubit.close();
    await hiveHost.deleteBox(HiveBoxNames.settings);
  });

  tearDownAll(() async {
    await hiveHost.dispose();
  });

  test('loads saved theme mode', () async {
    final box = await testStorage().openBox(HiveBoxNames.settings);
    await box.put('theme_mode', AppThemeMode.dark.name);

    await cubit.loadThemeMode();

    expect(cubit.state, AppThemeMode.dark);
  });

  test('changes to light mode', () async {
    await cubit.setThemeMode(AppThemeMode.light);

    expect(cubit.state, AppThemeMode.light);
  });

  test('changes to dark mode', () async {
    await cubit.setThemeMode(AppThemeMode.dark);

    expect(cubit.state, AppThemeMode.dark);
  });

  test('persist theme', () async {
    await cubit.setThemeMode(AppThemeMode.dark);

    final secondCubit = ThemeCubit(testStorage());
    addTearDown(secondCubit.close);
    await secondCubit.loadThemeMode();

    expect(secondCubit.state, AppThemeMode.dark);
  });
}
