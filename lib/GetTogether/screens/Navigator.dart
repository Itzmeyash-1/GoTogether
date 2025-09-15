import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/Profile/ProfileScreen.dart';
import 'package:gotogether/GetTogether/screens/earnings/Earnings.dart';
import 'package:gotogether/GetTogether/widgets/MenuDrawer.dart';
import 'package:gotogether/utils/Helper.dart';

import '../controllers/RideAnimationController.dart';
import 'HomeScreen.dart';


class ScreenNavigator extends StatelessWidget {
  const ScreenNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BottomNavigator());
    final rideController = Get.put(RideTextController()); // animation controller
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green.shade400,
        foregroundColor: Colors.black,
        elevation: 16,
        shape: const CircleBorder(),
        child: const Icon(Icons.directions_bike, size: 35),
        onPressed: () {},
      ),
      body: Stack(
        children: [
          Obx(() => IndexedStack(
            index: controller.selected.value,
            children: const [Homescreen(),Earnings(),Text("No History"),ProfileScreen(),],
          )),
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
                      const Icon(Icons.bike_scooter_outlined, color: Colors.blue),
                      const Icon(Icons.fast_forward_outlined, color: Colors.grey),
                    ],
                  ),
                );
              },
            ),
          ),


        ],
      ),
      bottomNavigationBar: Obx(() => ClipRRect(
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
              icon: Icon(Icons.chat),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_sharp),
              label: 'Profile',
            ),
          ],
        ),
      )),
    );
  }
}

class BottomNavigator extends GetxController {
  Rx<int> selected = 0.obs;
  void select(index) => selected.value = index;
}
