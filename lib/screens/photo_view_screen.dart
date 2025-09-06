import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';

class PhotoViewScreen extends StatelessWidget {
  final String photoId;
  final String imageUrl;

  const PhotoViewScreen({super.key, required this.photoId, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EventProvider>();
    final photo = provider.photos.firstWhere((p) => p.id == photoId);

    return Scaffold(
      appBar: AppBar(title: const Text("Photos")),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
          ),
          Center(
            child: InkWell(
              onTap: () => provider.toggleLike(photoId),
              borderRadius: BorderRadius.circular(30),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                ),
                child: Image.asset(
                  photo.isLiked ? "assets/select.png" : "assets/nonselect.png",
                  height: 40,
                  width: 40,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
