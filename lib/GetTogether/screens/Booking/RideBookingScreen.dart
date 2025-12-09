import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/buildDateSelector.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/buildToggleButtons.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/parcelForm.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/rideForm.dart';
import 'package:gotogether/common/bookRide.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:gotogether/GetTogether/controllers/RideBookingController.dart';

class RideBookingScreen extends StatelessWidget {
  const RideBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RideBookingController controller = Get.put(RideBookingController());
    final args = Get.arguments;
    if (args != null && args['tripType'] == 'parcel') {
      controller.isParcel.value = true;
    }

    final isDark = Helper.isdark(context);

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.grey.shade100,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Bookride(),

        backgroundColor: isDark?Colors.black:Colors.white,
        titleTextStyle: TextStyle(
          color: Colors.blueAccent.withOpacity(0.7),
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
        elevation: 1,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        child: Obx(() {
          final isParcel = controller.isParcel.value;
          final accentColor = isParcel ? Colors.green : Colors.teal;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Animated Title Section
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: Text(
                  isParcel ? "Send A Parcel 📦" : "Plan A Ride 🚗",
                  key: ValueKey(isParcel),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isParcel
                    ? "Share a parcel with someone traveling your way."
                    : "Find or offer a ride to your destination.",
                style: TextStyle(
                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 30),
              Center(
                child: buildToggleButtons(),
              ),

              const SizedBox(height: 30),
              buildDateSelector(color: accentColor),

              const SizedBox(height: 25),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: isParcel
                    ? parcelForm()
                    : rideForm(),
              ),

              const SizedBox(height: 45),
              Center(
                child: ElevatedButton.icon(
                  onPressed: controller.confirmBooking,
                  icon: const Icon(Icons.check_circle_outline, size: 22,color: Colors.blue,),
                  label: Text(
                    isParcel
                        ? "Confirm Parcel Booking"
                        : "Confirm Ride Booking",
                    style: const TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: isDark?Colors.white:Colors.black,
                    backgroundColor: accentColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          );
        }),
      ),
    );
  }




}
