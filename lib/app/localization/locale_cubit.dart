import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/storage/encrypted_hive_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._storage) : super(const Locale('en'));

  static const Locale english = Locale('en');
  static const Locale myanmar = Locale('my');
  static const String _localeKey = 'locale';

  final EncryptedHiveStorage _storage;

  Future<void> loadLocale() async {
    final box = await _storage.openBox(HiveBoxNames.settings);
    final languageCode = box.get(_localeKey) as String?;

    emit(_localeFrom(languageCode));
  }

  Future<void> setLocale(Locale locale) async {
    final supportedLocale = _localeFrom(locale.languageCode);
    final box = await _storage.openBox(HiveBoxNames.settings);

    await box.put(_localeKey, supportedLocale.languageCode);
    emit(supportedLocale);
  }

  Locale _localeFrom(String? languageCode) {
    return switch (languageCode) {
      'my' => myanmar,
      _ => english,
    };
  }
}
