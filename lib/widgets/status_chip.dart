import 'package:flutter/material.dart';

import '../models/watch_item.dart';

class StatusChip extends StatelessWidget {
  final WatchStatus? status;
  final bool selected;
  final VoidCallback onTap;

  const StatusChip({
    super.key,
    required this.status,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(status == null ? 'All' : status!.label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}
