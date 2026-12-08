import 'package:hive/hive.dart';

import '../models/watch_item.dart';

abstract class WatchlistStoreBase {
  List<Map<String, dynamic>> loadItems();

  Future<void> saveItems(List<WatchItem> items);
}

class WatchlistStore implements WatchlistStoreBase {
  final Box box;

  WatchlistStore(this.box);

  @override
  List<Map<String, dynamic>> loadItems() {
    final data = box.get('items');

    return data == null ? [] : List<Map<String, dynamic>>.from(data);
  }

  @override
  Future<void> saveItems(List<WatchItem> items) async {
    await box.put('items', items.map((item) => item.toMap()).toList());
  }
}
