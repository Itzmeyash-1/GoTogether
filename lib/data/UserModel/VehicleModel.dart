class VehicleModel {
  final String vehicleId;
  final String userId;
  final String type;
  final String make;
  final String model;
  final String year;
  final String regNumber;
  final int seats;
  final int parcelCapacityKg;
  final DateTime createdAt;

  /// NEW: store uploaded media URLs from Cloudinary
  final List<String> mediaUrls;

  VehicleModel({
    required this.vehicleId,
    required this.userId,
    required this.type,
    required this.make,
    required this.model,
    required this.year,
    required this.regNumber,
    required this.seats,
    required this.parcelCapacityKg,
    required this.createdAt,
    required this.mediaUrls,
  });

  Map<String, dynamic> toMap() {
    return {
      "vehicleId": vehicleId,
      "userId": userId,
      "type": type,
      "make": make,
      "model": model,
      "year": year,
      "regNumber": regNumber,
      "seats": seats,
      "parcelCapacityKg": parcelCapacityKg,
      "createdAt": createdAt,
      "mediaUrls": mediaUrls,
    };
  }

  factory VehicleModel.fromMap(Map<String, dynamic> map) {
    return VehicleModel(
      vehicleId: map["vehicleId"] ?? "",
      userId: map["userId"] ?? "",
      type: map["type"] ?? "",
      make: map["make"] ?? "",
      model: map["model"] ?? "",
      year: map["year"] ?? "",
      regNumber: map["regNumber"] ?? "",
      seats: (map["seats"] ?? 0) as int,
      parcelCapacityKg: (map["parcelCapacityKg"] ?? 0) as int,
      createdAt: (map["createdAt"] as DateTime?) ?? DateTime.now(),
      mediaUrls: (map["mediaUrls"] as List?)?.map((e) => e.toString()).toList() ?? <String>[],
    );
  }
}
