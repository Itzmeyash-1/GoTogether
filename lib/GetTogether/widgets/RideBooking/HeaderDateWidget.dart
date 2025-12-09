import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:gotogether/GetTogether/controllers/RideBookingController.dart';

class HeaderDateWidget extends StatelessWidget {
  const HeaderDateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final RideBookingController controller = Get.find<RideBookingController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final selectedDate = controller.travelDate.value;

      return Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric( vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey.shade900 : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.teal.withOpacity(0.4),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left: Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Available rides on",
                    style: TextStyle(
                      fontSize: 15,
                      color: isDark ? Colors.white70 : Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    selectedDate != null
                        ? DateFormat('EEE, dd MMM yyyy').format(selectedDate)
                        : "No date selected",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            ),

            // Right: Edit button
            TextButton.icon(
              onPressed: () => controller.pickDate(context),
              icon: const Icon(Icons.edit_calendar_rounded, size: 20),
              label: const Text("Edit"),
              style: TextButton.styleFrom(
                foregroundColor: Colors.teal,
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
