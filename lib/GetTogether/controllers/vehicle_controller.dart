import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/RIder/vehicle_media.dart';
import 'package:gotogether/data/UserModel/VehicleModel.dart';
import 'package:gotogether/data/repositories/vehicleRepository.dart';

class VehicleController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final type = ''.obs;
  final make = TextEditingController();
  final model = TextEditingController();
  final year = TextEditingController();
  final regNumber = TextEditingController();
  final seats = TextEditingController();
  final parcelCapacityKg = TextEditingController();

  late String vehicleId;

  @override
  void onInit() {
    super.onInit();
    // Pre-generate a vehicleId to use as folder in Cloudinary
    vehicleId = FirebaseFirestore.instance.collection("vehicles").doc().id;
  }

  @override
  void onClose() {
    make.dispose();
    model.dispose();
    year.dispose();
    regNumber.dispose();
    seats.dispose();
    parcelCapacityKg.dispose();
    super.onClose();
  }

  void onContinue() {
    if (!formKey.currentState!.validate()) return;

    if (type.value.isEmpty) {
      Get.snackbar("Vehicle Type Missing", "Please choose a vehicle type");
      return;
    }

    // Navigate to media upload screen (vehicleId is passed)
    Get.to(() => VehicleMediaScreen(vehicleId: vehicleId));
  }

  /// Save complete vehicle details WITH media URLs
  Future<void> saveVehicleDetails(List<String> mediaUrls) async {
    final userId = FirebaseAuth.instance.currentUser?.uid ?? "guest";

    final vehicle = VehicleModel(
      vehicleId: vehicleId,
      userId: userId,
      type: type.value,
      make: make.text.trim(),
      model: model.text.trim(),
      year: year.text.trim(),
      regNumber: regNumber.text.trim(),
      seats: int.tryParse(seats.text.trim()) ?? 0,
      parcelCapacityKg: int.tryParse(parcelCapacityKg.text.trim()) ?? 0,
      createdAt: DateTime.now(),
      mediaUrls: mediaUrls,
    );

    await VehicleRepository.saveVehicle(vehicle);

    Get.snackbar(
      "Success",
      "Vehicle details saved successfully!",
      backgroundColor: Colors.green.shade100,
      snackPosition: SnackPosition.BOTTOM,
    );

    Get.back(); // back from media screen
    Get.back(); // back from details screen (optional, adjust per your flow)
  }
}
