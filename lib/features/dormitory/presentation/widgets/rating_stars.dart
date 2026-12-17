import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({super.key, required this.rating, this.size = 20});

  final Object? rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: (rating as num?)?.toDouble() ?? 0,
      itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
      itemCount: 5,
      itemSize: size,
    );
  }
}
