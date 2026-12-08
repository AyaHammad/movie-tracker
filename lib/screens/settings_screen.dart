import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/settings_state.dart';
import '../state/watchlist_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsState>();
    final watchlist = context.watch<WatchlistState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Theme',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.system,
                label: Text('System'),
                icon: Icon(Icons.settings_suggest_outlined),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                label: Text('Light'),
                icon: Icon(Icons.light_mode_outlined),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text('Dark'),
                icon: Icon(Icons.dark_mode_outlined),
              ),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (selection) {
              context.read<SettingsState>().setThemeMode(selection.first);
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Statistics',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.open_in_new_outlined),
            title: const Text('App Opens'),
            trailing: Text(
              '${settings.appOpens}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.video_library_outlined),
            title: const Text('Watchlist Items'),
            trailing: Text(
              '${watchlist.items.length}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ValueListenableBuilder(
            valueListenable: context.read<SettingsState>().store.listenable,
            builder: (context, _, child) {
              return ListTile(
                leading: const Icon(Icons.sync_outlined),
                title: const Text('Hive Reactive'),
                trailing: Text('${context.read<SettingsState>().appOpens}'),
              );
            },
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'Movie & TV Watchlist',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
