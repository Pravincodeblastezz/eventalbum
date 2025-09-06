import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import 'photo_view_screen.dart';

class AlbumScreen extends StatefulWidget {
  final String eventId;
  final String eventName;

  const AlbumScreen({super.key, required this.eventId, required this.eventName});

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  @override
  void initState() {
    super.initState();
    // 🔥 run AFTER first frame is built to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventProvider>().loadPhotos(widget.eventId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EventProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(widget.eventName)),
      body: provider.loading
          ? const Center(
        child: CircularProgressIndicator(color: Color(0xFFFFC107)),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
        ),
        itemCount: provider.photos.length,
        itemBuilder: (context, index) {
          final photo = provider.photos[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PhotoViewScreen(
                    photoId: photo.id,
                    imageUrl: photo.imageUrl,
                  ),
                ),
              );
            },
            child: Container(
              color: Colors.grey[800],
              child: Image.network(photo.imageUrl, fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
