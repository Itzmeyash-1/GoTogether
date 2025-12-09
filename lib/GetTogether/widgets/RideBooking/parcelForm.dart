import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/controllers/RideBookingController.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/customField.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/glassCard.dart';

class parcelForm extends StatelessWidget {
  final color=Colors.green;
  const parcelForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller=Get.put(RideBookingController());
    return glassCard(
      color: color,
      title: "Parcel Details",
      icon: Icons.local_shipping_rounded,
      children: [
        customField(
          inputType: TextInputType.number,
          controller: controller.weightController,
          icon: Icons.scale_rounded,
          label: "Parcel Weight (kg)",
          hint: "Enter weight (e.g. 2.5)",
          color: color,
        ),
        const SizedBox(height: 15),
        customField(
          controller: controller.descriptionController,
          icon: Icons.description_outlined,
          label: "Parcel Description",
          hint: "Describe the parcel contents...",
          color: color,
          maxLines: 3,
        ),
      ],
    );;
  }
}
