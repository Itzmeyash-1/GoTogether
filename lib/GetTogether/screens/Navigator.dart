import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/Profile/ProfileScreen.dart';
import 'package:gotogether/GetTogether/screens/RIder/select_locations.dart';
import 'package:gotogether/GetTogether/screens/RIder/verify.dart';
import 'package:gotogether/GetTogether/screens/earnings/Earnings.dart';
import 'package:gotogether/GetTogether/screens/history/history.dart';
import 'package:gotogether/common/message_container.dart';
import 'package:gotogether/utils/Helper.dart';

import '../controllers/RideAnimationController.dart';
import 'HomeScreen.dart';

class ScreenNavigator extends StatelessWidget {
  const ScreenNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BottomNavigator());
    final rideController = Get.put(
      RideTextController(),
    ); // animation controller
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green.shade400,
        foregroundColor: Colors.black,
        elevation: 16,
        shape: const CircleBorder(),
        child: const Icon(Icons.directions_bike, size: 35),
        onPressed: () {
          false?Get.to(SelectLocationsScreen()):

          Get.defaultDialog(
            title: "",
            backgroundColor: Helper.isdark(context)?Colors.black:Colors.white,
            radius: 20,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

            content: Column(
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.verified_user_rounded,
                    size: 40,
                    color: Colors.blueAccent.shade400,
                  ),
                ),
                const SizedBox(height: 15),

                // 🪪 Title
                Text(
                  "Verify Your Driving License",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Helper.isdark(context)?Colors.white: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),

                // 📜 Description
                 Text(
                  "Before publishing your ride, please verify your driving license.\n\n"
                      "This ensures safety and trust within our community.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Helper.isdark(context)?Colors.white54:Colors.black54,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 25),

                // ✅ Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Cancel Button
                    OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.red.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding:
                        const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.red.shade400,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // Confirm Button
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                        Get.to(() =>  LicenseVerificationScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade500,
                        padding:
                        const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 4,
                      ),
                      child: const Text(
                        "Verify Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
              ],
            ),
          );

        },
      ),
      body: Stack(
        children: [
          Obx(
            () => IndexedStack(
              index: controller.selected.value,
              children: const [
                Homescreen(),
                Earnings(),
                History(),
                ProfileScreen(),
              ],
            ),
          ),
          //text ride
          Positioned(
            bottom: 2,
            left: 0,
            child: AnimatedBuilder(
              animation: rideController.animationController,
              builder: (context, child) {
                return SlideTransition(
                  position: rideController.slideAnimation,
                  child: Row(
                    children: [
                      Text(
                        "Create Ride",
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: Colors.green,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.bike_scooter_outlined,
                        color: Colors.blue,
                      ),
                      const Icon(
                        Icons.fast_forward_outlined,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Obx(()=>(controller.selected.value==0)?MessageContainer():SizedBox())
          ,
        ],
      ),
      bottomNavigationBar: Obx(
        () => ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Helper.isdark(context)
                ? Colors.grey.withOpacity(0.1)
                : Colors.grey.withOpacity(0.2),
            onTap: controller.select,
            elevation: 0,
            unselectedIconTheme: IconThemeData(
              color: isDark ? Colors.white : Colors.black,
            ),
            currentIndex: controller.selected.value,
            iconSize: 26,
            selectedItemColor: Colors.blue,
            selectedIconTheme: const IconThemeData(
              color: Colors.blue,
              size: 26,
            ),
            selectedFontSize: 14,
            showUnselectedLabels: false,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: 'Home',
                activeIcon: Icon(Icons.home_filled),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.monetization_on_outlined),
                label: 'Earnings',
                activeIcon: Icon(Icons.monetization_on),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.history),
                label: 'History',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_sharp),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomNavigator extends GetxController {
  Rx<int> selected = 0.obs;
  void select(index) => selected.value = index;
}
