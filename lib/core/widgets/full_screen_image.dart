import 'dart:io';

import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class FullScreenImage extends StatelessWidget {
  const FullScreenImage({super.key, this.imageUrl, this.file})
      : assert(imageUrl != null || file != null,
            'Either imageUrl or file is required');

  final String? imageUrl;
  final File? file;

  static Future<void> open(BuildContext context,
      {String? imageUrl, File? file}) {
    return Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => FullScreenImage(imageUrl: imageUrl, file: file),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final image = file != null
        ? Image.file(file!, fit: BoxFit.contain)
        : Image.network(
            imageUrl!,
            fit: BoxFit.contain,
            loadingBuilder: (context, child, progress) => progress == null
                ? child
                : const Center(child: CircularProgressIndicator()),
            errorBuilder: (context, error, stackTrace) => Center(
              child: Text(context.l10n.imageLoadFailed,
                  style: const TextStyle(color: Colors.white)),
            ),
          );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          boundaryMargin: const EdgeInsets.all(20),
          minScale: 0.5,
          maxScale: 4.0,
          child: image,
        ),
      ),
    );
  }
}

Future<void> showImageDialog(BuildContext context, String imageUrl) {
  return showDialog(
    context: context,
    builder: (context) => Dialog(child: Image.network(imageUrl)),
  );
}

class ImageGalleryViewer extends StatelessWidget {
  const ImageGalleryViewer({
    super.key,
    required this.images,
    this.initialIndex = 0,
    this.title = 'Image Viewer',
  });

  final List<String> images;
  final int initialIndex;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: PhotoViewGallery.builder(
        itemCount: images.length,
        builder: (context, index) => PhotoViewGalleryPageOptions(
          imageProvider: NetworkImage(images[index]),
          minScale: PhotoViewComputedScale.contained,
          maxScale: PhotoViewComputedScale.covered * 2,
        ),
        scrollPhysics: const BouncingScrollPhysics(),
        backgroundDecoration: const BoxDecoration(color: Colors.black),
        pageController: PageController(initialPage: initialIndex),
      ),
    );
  }
}
