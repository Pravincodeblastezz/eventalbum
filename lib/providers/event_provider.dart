import 'package:flutter/material.dart';
import '../models/event.dart';
import '../models/photo.dart';
import '../services/api_service.dart';

class EventProvider extends ChangeNotifier {
  List<Event> events = [];
  List<Photo> photos = [];
  bool loading = false;

  Future<void> loadEvents() async {
    loading = true;

    try {
      events = await ApiService.fetchEvents();
    } catch (e) {
      debugPrint("Error loading events: $e");
    } finally {
      loading = false;
      notifyListeners(); // ✅ only notify once
    }
  }

  Future<void> loadPhotos(String eventId) async {
    loading = true;

    try {
      photos = await ApiService.fetchPhotos(eventId);
    } catch (e) {
      debugPrint("Error loading photos: $e");
    } finally {
      loading = false;
      notifyListeners(); // ✅ only notify once
    }
  }

  void toggleLike(String photoId) {
    final index = photos.indexWhere((p) => p.id == photoId);
    if (index != -1) {
      photos[index].isLiked = !photos[index].isLiked;
      notifyListeners();
    }
  }
}
