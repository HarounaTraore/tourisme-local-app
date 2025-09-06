class TouristEvent {
  final String id;
  final String title;
  final String date; // ISO string for simplicity
  final String location;
  final String description;

  TouristEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.description,
  });

  factory TouristEvent.fromJson(Map<String, dynamic> json) => TouristEvent(
        id: json['id'],
        title: json['title'],
        date: json['date'],
        location: json['location'],
        description: json['description'],
      );
}
