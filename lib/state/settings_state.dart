import 'package:flutter/material.dart';

import '../storage/settings_store.dart';

class SettingsState extends ChangeNotifier {
  final SettingsStoreBase store;

  SettingsState(this.store) {
    loadSettings();
  }

  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  int _appOpens = 0;
  int get appOpens => _appOpens;

  void loadSettings() {
    _themeMode = store.loadThemeMode();
    _appOpens = store.appOpens;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await store.saveThemeMode(mode);
    notifyListeners();
  }

  Future<void> incrementAppOpens() async {
    await store.incrementAppOpens();
    _appOpens = store.appOpens;
    notifyListeners();
  }
}
