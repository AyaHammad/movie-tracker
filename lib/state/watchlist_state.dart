import 'package:flutter/foundation.dart';

import '../models/watch_item.dart';
import '../storage/watchlist_store.dart';

class WatchlistState extends ChangeNotifier {
  final WatchlistStoreBase store;

  WatchlistState(this.store) {
    loadItems();
  }

  List<WatchItem> _items = [];

  List<WatchItem> get items => List.unmodifiable(_items);

  void loadItems() {
    final maps = store.loadItems();

    _items = maps.map((map) => WatchItem.fromMap(map)).toList();

    notifyListeners();
  }

  WatchStatus? _selectedStatus;

  WatchStatus? get selectedStatus => _selectedStatus;

  void setStatus(WatchStatus? selectedStatus) {
    _selectedStatus = selectedStatus;
    notifyListeners();
  }

  List<WatchItem> get filteredItems {
    return _items.filterBy(_selectedStatus).sortByTitle;
  }

  Future<void> addItem(WatchItem item) async {
    _items.add(item);

    await store.saveItems(_items);

    notifyListeners();
  }

  Future<void> updateItem(int index, WatchItem item) async {
    _items[index] = item;

    await store.saveItems(_items);

    notifyListeners();
  }

  Future<void> deleteItem(int index) async {
    _items.removeAt(index);

    await store.saveItems(_items);

    notifyListeners();
  }
}
