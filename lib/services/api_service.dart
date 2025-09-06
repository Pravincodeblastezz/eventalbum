import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/event.dart';
import '../models/photo.dart';

class ApiService {
  static Future<List<Event>> fetchEvents() async {
    final response = await rootBundle.loadString('assets/mock_data.json');
    final data = json.decode(response) as Map<String, dynamic>;
    return (data['events'] as List).map((e) => Event.fromJson(e)).toList();
  }

  static Future<List<Photo>> fetchPhotos(String eventId) async {
    final response = await rootBundle.loadString('assets/mock_data.json');
    final data = json.decode(response) as Map<String, dynamic>;
    return (data['photos'][eventId] as List).map((p) => Photo.fromJson(p)).toList();
  }
}
