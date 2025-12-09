import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gotogether/data/UserModel/VehicleModel.dart';


class VehicleRepository {
  static final _db = FirebaseFirestore.instance;

  /// Save new vehicle (NO photos, NO videos)
  static Future<void> saveVehicle(VehicleModel vehicle) async {
    try{
      await _db.collection("vehicles").doc(vehicle.vehicleId).set(vehicle.toMap());
    }catch(e){
      throw e;
    }

  }

  /// Fetch single vehicle
  static Future<VehicleModel?> getVehicleById(String vehicleId) async {
    DocumentSnapshot doc =
    await _db.collection("vehicles").doc(vehicleId).get();

    if (doc.exists) {
      return VehicleModel.fromMap(doc.data() as Map<String, dynamic>);
    }
    return null;
  }

  /// Fetch all vehicles of a user
  static Future<List<VehicleModel>> getVehiclesByUser(String userId) async {
    QuerySnapshot query = await _db
        .collection("vehicles")
        .where("userId", isEqualTo: userId)
        .orderBy("createdAt", descending: true)
        .get();

    return query.docs
        .map((doc) => VehicleModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList();
  }

  /// Delete a vehicle record (does NOT delete cloudinary images)
  static Future<void> deleteVehicle(String vehicleId) async {
    await _db.collection("vehicles").doc(vehicleId).delete();
  }
}
