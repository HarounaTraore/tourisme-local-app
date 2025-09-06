class TouristSite {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double lat;
  final double lng;
  final String category;
  final String openingHours;
  final String price;

  TouristSite({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.lat,
    required this.lng,
    required this.category,
    required this.openingHours,
    required this.price,
  });

  factory TouristSite.fromJson(Map<String, dynamic> json) => TouristSite(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        imageUrl: json['imageUrl'],
        lat: (json['lat'] as num).toDouble(),
        lng: (json['lng'] as num).toDouble(),
        category: json['category'] ?? 'general',
        openingHours: json['openingHours'] ?? '',
        price: json['price'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'imageUrl': imageUrl,
        'lat': lat,
        'lng': lng,
        'category': category,
        'openingHours': openingHours,
        'price': price,
      };
}
