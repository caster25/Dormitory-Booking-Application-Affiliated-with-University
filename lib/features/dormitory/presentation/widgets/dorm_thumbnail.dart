import 'package:flutter/material.dart';

class DormThumbnail extends StatelessWidget {
  const DormThumbnail({super.key, required this.dorm, this.size = 50});

  final Map<String, dynamic> dorm;
  final double size;

  @override
  Widget build(BuildContext context) {
    final images = dorm['imageUrl'];
    final url = images is List && images.isNotEmpty && images.first is String
        ? images.first as String
        : null;
    if (url == null) return Icon(Icons.image, size: size);
    return Image.network(
      url,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Icon(Icons.error, size: size),
    );
  }
}
