import 'package:flutter/material.dart';

import '../models/watch_item.dart';

class WatchItemCard extends StatelessWidget {
  final WatchItem item;
  final VoidCallback onTap;

  const WatchItemCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: Text(item.status.label),
        title: Text(item.title),
        subtitle: Text('${item.type.label} • ${item.genre.label}'),
        trailing: Text('⭐ ${item.rating}/5'),
      ),
    );
  }
}
