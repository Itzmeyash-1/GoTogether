import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/Booking/Bookings.dart';
import 'package:gotogether/common/bookRide.dart';

class RideBookingController extends GetxController {
  // Observables
  var isParcel = false.obs;
  var travelDate = Rxn<DateTime>();

  // Controllers
  final weightController = TextEditingController();
  final descriptionController = TextEditingController();
  final passengers=1.obs;

  void increment(){
    if(passengers.value<4){
      passengers.value=passengers.value+1;
    }

  }
  void decrement(){
    if(passengers.value>1){
      passengers.value=passengers.value-1;
    }
  }

  void toggleMode(bool value) {
    isParcel.value = value;
  }

  void pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: travelDate.value ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Colors.teal),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) travelDate.value = picked;
  }

  bool validate() {
    if (travelDate.value == null) {
      Get.snackbar("Missing Info", "Please select your travel date",
          backgroundColor: Colors.redAccent.withOpacity(0.8),
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }

    if (isParcel.value) {
      if (weightController.text.trim().isEmpty) {
        Get.snackbar("Missing Info", "Please enter all parcel details",
            backgroundColor: Colors.redAccent.withOpacity(0.8),
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM);
        return false;
      }
    }

    return true;
  }

  void confirmBooking() {
    if (!validate()) return;
    Get.to(
      Bookings()
    );

  }

  String _formattedDate() {
    if (travelDate.value == null) return "";
    final d = travelDate.value!;
    return "${d.day}-${d.month}-${d.year}";
  }
}
