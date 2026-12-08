import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movie_tracker/main.dart';
import 'package:provider/provider.dart';

import 'package:movie_tracker/models/watch_item.dart';
import 'package:movie_tracker/storage/watchlist_store.dart';
import 'package:movie_tracker/storage/settings_store.dart';
import 'package:movie_tracker/state/watchlist_state.dart';
import 'package:movie_tracker/state/settings_state.dart';

class FakeWatchlistStore implements WatchlistStoreBase {
  List<Map<String, dynamic>> _items = [];

  @override
  List<Map<String, dynamic>> loadItems() {
    return List<Map<String, dynamic>>.from(_items);
  }

  @override
  Future<void> saveItems(List<WatchItem> items) async {
    _items = items.map((item) => item.toMap()).toList();
  }
}

class FakeSettingsStore implements SettingsStoreBase {
  ThemeMode _themeMode = ThemeMode.system;
  int _appOpens = 0;

  final ValueNotifier<Object?> _listenable = ValueNotifier<Object?>(null);

  @override
  ThemeMode loadThemeMode() {
    return _themeMode;
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    _listenable.value = mode;
  }

  @override
  Future<void> incrementAppOpens() async {
    _appOpens++;
    _listenable.value = _appOpens;
  }

  @override
  int get appOpens => _appOpens;

  @override
  ValueListenable<Object?> get listenable => _listenable;
}

void main() {
  testWidgets('shows empty state when watchlist is empty', (
    WidgetTester tester,
  ) async {
    final watchlistStore = FakeWatchlistStore();
    final settingsStore = FakeSettingsStore();

    final watchlistState = WatchlistState(watchlistStore);
    final settingsState = SettingsState(settingsStore);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: watchlistState),
          ChangeNotifierProvider.value(value: settingsState),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pump();

    expect(find.text('My Watchlist'), findsOneWidget);
    expect(find.text('No Movies Yet'), findsOneWidget);
  });

  testWidgets('adds a movie through the form and shows it in the list', (
    WidgetTester tester,
  ) async {
    final watchlistStore = FakeWatchlistStore();
    final settingsStore = FakeSettingsStore();

    final watchlistState = WatchlistState(watchlistStore);
    final settingsState = SettingsState(settingsStore);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: watchlistState),
          ChangeNotifierProvider.value(value: settingsState),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pump();

    // Open the Add screen.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('Add to Watchlist'), findsOneWidget);

    // Enter movie title.
    await tester.enterText(find.byType(TextFormField).first, 'Inception');

    // Scroll down.
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -600),
    );

    await tester.pump();

    // Tap Save.
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // Check that the movie appears in the watchlist.
    expect(find.text('Inception'), findsOneWidget);
  });
}
