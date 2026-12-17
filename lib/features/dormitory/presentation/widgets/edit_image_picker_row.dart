import 'dart:io';

import 'package:dorm_app/core/widgets/full_screen_image.dart';
import 'package:flutter/material.dart';

/// Shows already-uploaded images (by URL) followed by newly picked files.
class EditImageRow extends StatelessWidget {
  const EditImageRow({
    super.key,
    required this.imageUrls,
    required this.newImages,
    required this.onDeleteUrl,
    required this.onDeleteFile,
  });

  final List<String> imageUrls;
  final List<File> newImages;
  final ValueChanged<int> onDeleteUrl;
  final ValueChanged<int> onDeleteFile;

  @override
  Widget build(BuildContext context) {
    final count = imageUrls.length + newImages.length;
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: count,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isUrl = index < imageUrls.length;
          final fileIndex = index - imageUrls.length;
          final image = isUrl
              ? Image.network(imageUrls[index],
                  width: 150, height: 150, fit: BoxFit.cover)
              : Image.file(newImages[fileIndex],
                  width: 150, height: 150, fit: BoxFit.cover);
          return Stack(
            children: [
              GestureDetector(
                onTap: () => FullScreenImage.open(
                  context,
                  imageUrl: isUrl ? imageUrls[index] : null,
                  file: isUrl ? null : newImages[fileIndex],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: image,
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () =>
                      isUrl ? onDeleteUrl(index) : onDeleteFile(fileIndex),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
