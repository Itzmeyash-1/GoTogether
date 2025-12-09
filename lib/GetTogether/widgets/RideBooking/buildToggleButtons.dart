import 'package:flutter/material.dart';
import 'package:gotogether/GetTogether/controllers/RideBookingController.dart';
import 'package:get/get.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/toggleButton.dart';

class buildToggleButtons extends StatelessWidget {
  const buildToggleButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller=Get.put(RideBookingController());
    final isParcel=controller.isParcel.value;
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color:Colors.grey.withOpacity(0.5),
        borderRadius: BorderRadius.circular(40),


      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          toggleButton(
            title: "Ride",
            icon: Icons.directions_car_rounded,
            isActive: !isParcel,
            color: Colors.teal,
            onTap: () => controller.toggleMode(false),
          ),
          toggleButton(
            title: "Parcel",
            icon: Icons.local_shipping_rounded,
            isActive: isParcel,
            color: Colors.green,
            onTap: () => controller.toggleMode(true),
          ),
        ],
      ),
    );
  }
}
