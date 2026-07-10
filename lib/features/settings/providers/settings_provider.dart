import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/dependency_injection.dart';
import '../../../core/services/hive_service.dart';
import '../models/app_settings.dart';

class SettingsNotifier extends StateNotifier<AppSettings> {
  final HiveService _hiveService = getIt<HiveService>();

  SettingsNotifier() : super(const AppSettings(isDarkModeEnabled: false)) {
    loadSettings();
  }

  void loadSettings() {
    final isDark = _hiveService.getDarkMode();
    state = AppSettings(isDarkModeEnabled: isDark);
  }

  Future<void> toggleDarkMode(bool isEnabled) async {
    await _hiveService.saveDarkMode(isEnabled);
    state = AppSettings(isDarkModeEnabled: isEnabled);
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings>((ref) {
  return SettingsNotifier();
});
