import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/controllers/vehicle_media_controller.dart';
import 'package:gotogether/GetTogether/controllers/vehicle_controller.dart';
import 'package:gotogether/GetTogether/screens/RIder/select_locations.dart';
import 'package:gotogether/utils/Helper.dart';

class VehicleMediaScreen extends StatelessWidget {
  final String vehicleId;
  VehicleMediaScreen({super.key, required this.vehicleId}) {
    // Ensure a single instance tied to this vehicleId
    Get.put(VehicleMediaController(vehicleId: vehicleId), permanent: false);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<VehicleMediaController>();
    final bool isDark = Helper.isdark(context);

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.blueAccent),
        title: Text(
          "Upload Vehicle Media",
          style: TextStyle(
            color: isDark ? Colors.white : Colors.blueAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Upload photos or videos of your vehicle.\nMinimum 1 photo required.",
                style: TextStyle(
                  color: isDark ? Colors.white70 : Colors.black87,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Obx(
                    () => Stack(
                  children: [
                    GridView.builder(
                      itemCount: controller.localFiles.length + 1,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (_, index) {
                        if (index == controller.localFiles.length) {
                          return _addButton(context, controller);
                        }

                        final File file = controller.localFiles[index];
                        final bool isImage = controller.isImageFile(file);

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // Show image preview or a video placeholder
                              if (isImage)
                                Image.file(file, fit: BoxFit.cover)
                              else
                                Container(
                                  color: isDark ? Colors.grey.shade900 : Colors.white,
                                  child: const Center(
                                    child: Icon(Icons.videocam, size: 40),
                                  ),
                                ),

                              // Delete FAB
                              Positioned(
                                top: 5,
                                right: 5,
                                child: GestureDetector(
                                  onTap: () => controller.deleteMedia(index),
                                  child: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.6),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.close,
                                      size: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    if (controller.isUploading.value)
                      Container(
                        color: Colors.black.withOpacity(0.3),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // CONTINUE BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (controller.validateMedia()) {
                    await Get.find<VehicleController>()
                        .saveVehicleDetails(controller.mediaUrls);

                    Get.snackbar(
                      "Success",
                      "Vehicle uploaded successfully!",
                      snackPosition: SnackPosition.BOTTOM,
                    );
                    Get.to(SelectLocationsScreen());
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Continue →",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Upload Button (+)
  Widget _addButton(BuildContext context, VehicleMediaController controller) {
    final bool isDark = Helper.isdark(context);

    return GestureDetector(
      onTap: () => controller.pickMedia(),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Colors.grey.shade900 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.white54 : Colors.blueAccent,
            width: 2,
          ),
        ),
        child: const Center(
          child: Icon(Icons.add, size: 35, color: Colors.blueAccent),
        ),
      ),
    );
  }
}
