import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/watch_item.dart';
import '../state/watchlist_state.dart';
import '../widgets/rating_selector.dart';

class EditScreen extends StatefulWidget {
  final WatchItem? item;

  const EditScreen({super.key, this.item});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  WatchType selectedType = WatchType.movie;
  Genre selectedGenre = Genre.action;
  WatchStatus selectedStatus = WatchStatus.toWatch;

  int selectedYear = DateTime.now().year;
  int selectedRating = 0;

  @override
  void initState() {
    super.initState();

    yearController.text = selectedYear.toString();

    if (widget.item != null) {
      final item = widget.item!;

      titleController.text = item.title;
      yearController.text = item.year.toString();

      selectedType = item.type;
      selectedGenre = item.genre;
      selectedStatus = item.status;
      selectedYear = item.year;
      selectedRating = item.rating;

      notesController.text = item.notes;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    yearController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.read<WatchlistState>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item == null ? 'Add to Watchlist' : 'Edit Item'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'Enter movie or series title',
                  prefixIcon: Icon(Icons.movie_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              SegmentedButton<WatchType>(
                segments: const [
                  ButtonSegment(
                    value: WatchType.movie,
                    label: Text('Movie'),
                    icon: Icon(Icons.movie),
                  ),
                  ButtonSegment(
                    value: WatchType.series,
                    label: Text('Series'),
                    icon: Icon(Icons.tv),
                  ),
                ],
                selected: {selectedType},
                onSelectionChanged: (selection) {
                  setState(() {
                    selectedType = selection.first;
                  });
                },
              ),

              const SizedBox(height: 16),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Genre',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              Wrap(
                spacing: 8,
                children: Genre.values.map((genre) {
                  return ChoiceChip(
                    label: Text(genre.label),
                    selected: selectedGenre == genre,
                    onSelected: (_) {
                      setState(() {
                        selectedGenre = genre;
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                children: WatchStatus.values.map((status) {
                  return ChoiceChip(
                    label: Text(status.label),
                    selected: selectedStatus == status,
                    onSelected: (_) {
                      setState(() {
                        selectedStatus = status;
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: yearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Year',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a year';
                  }

                  final year = int.tryParse(value.trim());

                  if (year == null) {
                    return 'Please enter a valid year';
                  }

                  if (year < 1900 || year > DateTime.now().year) {
                    return 'Please enter a valid year';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              RatingSelector(
                rating: selectedRating,
                onChanged: (value) {
                  setState(() {
                    selectedRating = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: notesController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  hintText: 'Add some notes...',
                  prefixIcon: Icon(Icons.notes_outlined),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }

                    final newItem = WatchItem(
                      id: widget.item?.id ?? UniqueKey().toString(),
                      title: titleController.text.trim(),
                      type: selectedType,
                      genre: selectedGenre,
                      status: selectedStatus,
                      year: int.parse(yearController.text.trim()),
                      rating: selectedRating,
                      notes: notesController.text.trim(),
                    );

                    if (widget.item == null) {
                      await state.addItem(newItem);
                    } else {
                      final index = state.items.indexWhere(
                        (item) => item.id == widget.item!.id,
                      );

                      if (index != -1) {
                        await state.updateItem(index, newItem);
                      }
                    }

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.save),
                  label: const Text('Save'),
                ),
              ),

              const SizedBox(height: 16),

              if (widget.item != null)
                TextButton.icon(
                  onPressed: () async {
                    final index = state.items.indexWhere(
                      (item) => item.id == widget.item!.id,
                    );

                    if (index != -1) {
                      await state.deleteItem(index);
                    }

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
