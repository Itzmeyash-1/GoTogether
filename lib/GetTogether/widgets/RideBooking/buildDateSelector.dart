import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:gotogether/GetTogether/controllers/RideBookingController.dart';

class buildDateSelector extends StatelessWidget {
  final Color color;
  const buildDateSelector({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    final controller=Get.put(RideBookingController());
    return Obx(() {
      final date = controller.travelDate.value;
      return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => controller.pickDate(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withOpacity(0.15), Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.15),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(Icons.calendar_month_rounded, color: color, size: 24),
              const SizedBox(width: 12),
              Text(
                date != null
                    ? "Travel Date: ${date.day}-${date.month}-${date.year}"
                    : "Select your travel date",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Icon(Icons.edit_calendar_rounded, color: Colors.grey),
            ],
          ),
        ),
      );
    });
  }
}
