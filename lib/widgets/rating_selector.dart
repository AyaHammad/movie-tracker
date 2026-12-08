import 'package:flutter/material.dart';

class RatingSelector extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onChanged;

  const RatingSelector({
    super.key,
    required this.rating,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (index) {
        return IconButton(
          onPressed: () => onChanged(index + 1),
          icon: Icon(index < rating ? Icons.star : Icons.star_border),
        );
      }),
    );
  }
}
