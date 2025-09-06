class Event {
  final String id;
  final String name;
  final String thumbnailUrl;

  Event({required this.id, required this.name, required this.thumbnailUrl});

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      name: json['name'],
      thumbnailUrl: json['thumbnailUrl'],
    );
  }
}
