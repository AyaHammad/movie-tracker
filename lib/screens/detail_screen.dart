import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/watch_item.dart';
import '../state/watchlist_state.dart';
import 'edit_screen.dart';

class DetailScreen extends StatelessWidget {
  final WatchItem item;

  const DetailScreen({super.key, required this.item});
  @override
  Widget build(BuildContext context) {
    final state = context.read<WatchlistState>();
    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditScreen(item: item)),
              );
            },
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            onPressed: () async {
              final index = state.items.indexOf(item);
              await state.deleteItem(index);

              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(item.type.label),
                const SizedBox(width: 12),
                Text(item.genre.label),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Status: ${item.status.label}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text('Year: ${item.year}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Text(
              'Rating: ⭐ ${item.rating}/5',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            Text(
              'Notes',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(item.notes.isEmpty ? 'No notes added.' : item.notes),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
