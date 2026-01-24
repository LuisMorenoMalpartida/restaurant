class Restaurant {
  final int? id;
  final String name;
  final String? note;
  final String? photoPath;
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;

  Restaurant({
    this.id,
    required this.name,
    this.note,
    this.photoPath,
    this.latitude,
    this.longitude,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "note": note,
      "photoPath": photoPath,
      "latitude": latitude,
      "longitude": longitude,
      "createdAt": createdAt.toIso8601String(),
    };
  }

  factory Restaurant.fromMap(Map<String, dynamic> map) {
    return Restaurant(
      id: map["id"],
      name: map["name"],
      note: map["note"],
      photoPath: map["photoPath"],
      latitude: map["latitude"],
      longitude: map["longitude"],
      createdAt: DateTime.parse(map["createdAt"]),
    );
  }
}
