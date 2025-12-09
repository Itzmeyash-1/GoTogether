import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gotogether/GetTogether/cloudinary_service.dart';
import 'package:gotogether/utils/PopUps/Loaders.dart';

class VehicleMediaController extends GetxController {
  final String vehicleId;
  VehicleMediaController({required this.vehicleId});

  final ImagePicker picker = ImagePicker();

  /// Local files for preview only
  final RxList<File> localFiles = <File>[].obs;

  /// Uploaded Cloudinary URLs (kept in same order as localFiles)
  final RxList<String> mediaUrls = <String>[].obs;

  /// Upload state
  final RxBool isUploading = false.obs;

  /// Pick one image/video (you can upgrade to allow multiple later)
  Future<void> pickMedia() async {
    try {
      final XFile? pickedFile = await picker.pickMedia();
      if (pickedFile == null) return;

      final file = File(pickedFile.path);
      localFiles.add(file);

      // Upload to Cloudinary
      final uid = FirebaseAuth.instance.currentUser?.uid ?? "guest";
      isUploading.value = true;

      final uploadedUrl = await CloudinaryService.uploadFile(
        file: file,
        folder: "vehicles/$uid/$vehicleId",
      );

      isUploading.value = false;

      if (uploadedUrl != null) {
        mediaUrls.add(uploadedUrl);
      } else {
        // revert local preview if upload failed
        localFiles.removeLast();
        Get.snackbar(
          "Upload Failed",
          "Could not upload to Cloudinary",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      isUploading.value = false;
      // Use your app's loader/snackbar
      Loaders.errorsnackbar(title: e.toString());
    }
  }

  /// Delete media at specific index
  void deleteMedia(int index) {
    if (index < 0 || index >= localFiles.length) return;
    localFiles.removeAt(index);
    if (index < mediaUrls.length) {
      mediaUrls.removeAt(index);
    }
  }

  /// At least 1 uploaded media required
  bool validateMedia() {
    if (mediaUrls.isEmpty) {
      Get.snackbar(
        "Error",
        "Please upload at least one vehicle photo.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    return true;
  }

  /// Utility: detect if file is image based on extension (for preview)
  bool isImageFile(File file) {
    final name = file.path.toLowerCase();
    return name.endsWith(".png") ||
        name.endsWith(".jpg") ||
        name.endsWith(".jpeg") ||
        name.endsWith(".gif") ||
        name.endsWith(".webp") ||
        name.endsWith(".bmp") ||
        name.endsWith(".heic");
  }
}
