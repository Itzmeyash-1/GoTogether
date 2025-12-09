import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/RIder/vehicle_details.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:image_picker/image_picker.dart';

class LicenseVerificationController extends GetxController {
  final Rx<File?> licenseImage = Rx<File?>(null);
  final RxBool isVerifying = false.obs;
  final picker = ImagePicker();

  Future<void> pickLicenseImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      licenseImage.value = File(pickedFile.path);
    } else {
      Get.snackbar("No Image Selected", "Please choose an image of your license.",snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> verifyLicense() async {
    if (licenseImage.value == null) {
      Get.snackbar("Upload Required", "Please upload your driving license before verifying.",snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isVerifying.value = true;

    // Simulate verification delay (e.g., API call)
    await Future.delayed(const Duration(seconds: 1));

    isVerifying.value = false;

    // Show success dialog
    Get.defaultDialog(
      title: "",
      contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
      backgroundColor:Helper.isdark(Get.context!)?Colors.black87: Colors.white,
      radius: 20,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFE8F5E9),
            ),
            padding: const EdgeInsets.all(20),
            child: const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 60,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Verification Successful 🎉",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Your driving license has been verified successfully!",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Get.back(); // Close dialog
                Get.to(() => VehicleDetailsScreen()); // Navigate
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 3,
              ),
              child: const Text(
                "Continue",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
