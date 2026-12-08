import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class SettingsStoreBase {
  ThemeMode loadThemeMode();

  Future<void> saveThemeMode(ThemeMode mode);

  Future<void> incrementAppOpens();

  int get appOpens;

  ValueListenable<Object?> get listenable;
}

class SettingsStore implements SettingsStoreBase {
  final Box box;

  SettingsStore(this.box);

  @override
  ThemeMode loadThemeMode() {
    final theme = box.get('theme', defaultValue: 'system');

    switch (theme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    await box.put('theme', mode.name);
  }

  @override
  Future<void> incrementAppOpens() async {
    final current = appOpens;
    await box.put('appOpens', current + 1);
  }

  @override
  int get appOpens {
    return box.get('appOpens', defaultValue: 0);
  }

  @override
  ValueListenable<Object?> get listenable => box.listenable();
}
