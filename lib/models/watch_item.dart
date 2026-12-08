import 'package:flutter/foundation.dart';

enum WatchStatus { toWatch, watched, watching }

enum WatchType { movie, series }

enum Genre { action, comedy, drama, sciFi, horror, romance }

extension WatchStatusExtension on WatchStatus {
  String get label {
    switch (this) {
      case WatchStatus.toWatch:
        return 'To Watch';
      case WatchStatus.watching:
        return 'Watching';
      case WatchStatus.watched:
        return 'Watched';
    }
  }
}

extension WatchTypeExtension on WatchType {
  String get label {
    switch (this) {
      case WatchType.movie:
        return 'Movie';
      case WatchType.series:
        return 'Series';
    }
  }
}

extension GenreExtension on Genre {
  String get label {
    switch (this) {
      case Genre.action:
        return 'Action';
      case Genre.comedy:
        return 'Comedy';
      case Genre.drama:
        return 'Drama';
      case Genre.sciFi:
        return 'SciFi';
      case Genre.horror:
        return 'Horror';
      case Genre.romance:
        return 'Romance';
    }
  }
}

class WatchItem {
  final String id;
  final String title;
  final WatchType type;
  final Genre genre;
  final WatchStatus status;
  final int year;
  final int rating;
  final String notes;

  const WatchItem({
    required this.id,
    required this.title,
    required this.type,
    required this.genre,
    required this.status,
    required this.year,
    this.rating = 0,
    this.notes = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type.name,
      'genre': genre.name,
      'status': status.name,
      'year': year,
      'rating': rating,
      'notes': notes,
    };
  }

  factory WatchItem.fromMap(Map<String, dynamic> map) {
    return WatchItem(
      id: map['id'] as String? ?? UniqueKey().toString(),
      title: map['title'] as String,
      type: WatchType.values.firstWhere((value) => value.name == map['type']),
      genre: Genre.values.firstWhere((value) => value.name == map['genre']),
      status: WatchStatus.values.firstWhere(
        (value) => value.name == map['status'],
      ),
      year: map['year'] as int,
      rating: map['rating'] as int? ?? 0,
      notes: map['notes'] as String? ?? '',
    );
  }
}

extension WatchItemListExtension on List<WatchItem> {
  List<WatchItem> get sortByTitle {
    final result = List<WatchItem>.from(this);

    result.sort(
      (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
    );

    return result;
  }

  List<WatchItem> filterBy(WatchStatus? status) {
    if (status == null) {
      return List<WatchItem>.from(this);
    }

    return where((item) => item.status == status).toList();
  }
}
