import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/storage/encrypted_hive_storage.dart';
import 'app_theme_mode.dart';

class ThemeCubit extends Cubit<AppThemeMode> {
  ThemeCubit(this._storage) : super(AppThemeMode.system);

  static const String _themeModeKey = 'theme_mode';

  final EncryptedHiveStorage _storage;

  Future<void> loadThemeMode() async {
    final box = await _storage.openBox(HiveBoxNames.settings);
    final themeModeName = box.get(_themeModeKey) as String?;

    emit(AppThemeMode.fromName(themeModeName));
  }

  Future<void> setThemeMode(AppThemeMode themeMode) async {
    final box = await _storage.openBox(HiveBoxNames.settings);

    await box.put(_themeModeKey, themeMode.name);
    emit(themeMode);
  }
}
