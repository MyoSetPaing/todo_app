import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/app/localization/locale_cubit.dart';
import 'package:todo_app/core/storage/encrypted_hive_storage.dart';

import '../helpers/test_storage.dart';

void main() {
  late TestHiveHost hiveHost;
  late LocaleCubit cubit;

  setUpAll(() {
    hiveHost = TestHiveHost.init('locale_cubit_test');
  });

  setUp(() {
    cubit = LocaleCubit(testStorage());
  });

  tearDown(() async {
    await cubit.close();
    await hiveHost.deleteBox(HiveBoxNames.settings);
  });

  tearDownAll(() async {
    await hiveHost.dispose();
  });

  test('loads saved locale', () async {
    final box = await testStorage().openBox(HiveBoxNames.settings);
    await box.put('locale', 'my');

    await cubit.loadLocale();

    expect(cubit.state, const Locale('my'));
  });

  test('changes to Myanmar locale', () async {
    await cubit.setLocale(const Locale('my'));

    expect(cubit.state, const Locale('my'));
  });

  test('changes to English locale', () async {
    await cubit.setLocale(const Locale('en'));

    expect(cubit.state, const Locale('en'));
  });

  test('persist locale', () async {
    await cubit.setLocale(const Locale('my'));

    final secondCubit = LocaleCubit(testStorage());
    addTearDown(secondCubit.close);
    await secondCubit.loadLocale();

    expect(secondCubit.state, const Locale('my'));
  });
}
