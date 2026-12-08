import 'package:flutter_test/flutter_test.dart';

import 'package:movie_tracker/models/watch_item.dart';
import 'package:movie_tracker/state/watchlist_state.dart';
import 'package:movie_tracker/storage/watchlist_store.dart';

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

void main() {
  test('adds an item to the watchlist', () async {
    final store = FakeWatchlistStore();
    final state = WatchlistState(store);

    final item = WatchItem(
      id: '1',
      title: 'Inception',
      type: WatchType.movie,
      genre: Genre.sciFi,
      status: WatchStatus.toWatch,
      year: 2010,
      rating: 5,
    );

    await state.addItem(item);

    expect(state.items.length, 1);
    expect(state.items.first.title, 'Inception');
  });

  test('filters, sorts, and deletes watchlist items', () async {
    final store = FakeWatchlistStore();
    final state = WatchlistState(store);

    await state.addItem(
      const WatchItem(
        id: '1',
        title: 'Zebra',
        type: WatchType.movie,
        genre: Genre.action,
        status: WatchStatus.toWatch,
        year: 2020,
      ),
    );

    await state.addItem(
      const WatchItem(
        id: '2',
        title: 'Alpha',
        type: WatchType.movie,
        genre: Genre.drama,
        status: WatchStatus.watched,
        year: 2021,
      ),
    );

    state.setStatus(WatchStatus.toWatch);

    expect(state.filteredItems, hasLength(1));
    expect(state.filteredItems.first.title, 'Zebra');

    state.setStatus(null);

    expect(
      state.filteredItems.map((item) => item.title),
      orderedEquals(['Alpha', 'Zebra']),
    );

    await state.deleteItem(0);

    expect(state.items, hasLength(1));
  });
}