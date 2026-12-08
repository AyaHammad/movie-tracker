import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'storage/watchlist_store.dart';
import 'storage/settings_store.dart';
import 'state/watchlist_state.dart';
import 'state/settings_state.dart';
import 'package:provider/provider.dart';
import 'screens/watchlist_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  final watchlistBox = await Hive.openBox('watchlistBox');
  final settingsBox = await Hive.openBox('settingsBox');
  final watchlistStore = WatchlistStore(watchlistBox);
  final settingsStore = SettingsStore(settingsBox);
  final settingsState = SettingsState(settingsStore);
  await settingsState.incrementAppOpens();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WatchlistState(watchlistStore)),
        ChangeNotifierProvider.value(value: settingsState),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<SettingsState>().themeMode;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const WatchlistScreen(),
    );
  }
}
