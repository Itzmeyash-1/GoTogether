class CityModel {
  final String name;
  final double latitude;
  final double longitude;

  CityModel({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    try {
      final geometry = json['geometry'];
      final coords = geometry['coordinates'] as List;
      return CityModel(
        name: json['properties']['name'] ?? '',
        latitude: coords[1].toDouble(),
        longitude: coords[0].toDouble(),
      );
    } catch (e) {
      print("⚠️ Skipped one malformed entry: $e");
      return CityModel(name: '', latitude: 0, longitude: 0);
    }
  }
}
