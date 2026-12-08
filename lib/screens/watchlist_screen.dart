import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/watch_item.dart';
import '../state/watchlist_state.dart';
import '../widgets/status_chip.dart';
import '../widgets/empty_state.dart';
import '../widgets/watch_item_card.dart';
import 'edit_screen.dart';
import 'detail_screen.dart';
import 'settings_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<WatchlistState>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text(
          'My Watchlist',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),

      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                StatusChip(
                  status: null,
                  selected: state.selectedStatus == null,
                  onTap: () => context.read<WatchlistState>().setStatus(null),
                ),
                const SizedBox(width: 8),
                ...WatchStatus.values.map((status) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: StatusChip(
                      status: status,
                      selected: state.selectedStatus == status,
                      onTap: () =>
                          context.read<WatchlistState>().setStatus(status),
                    ),
                  );
                }),
              ],
            ),
          ),
          Expanded(
            child: state.filteredItems.isEmpty
                ? const EmptyState(
                    title: 'No Movies Yet',
                    message: 'Start building your watchlist!',
                  )
                : ListView.builder(
                    itemCount: state.filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = state.filteredItems[index];

                      return WatchItemCard(
                        item: item,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailScreen(item: item),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EditScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
