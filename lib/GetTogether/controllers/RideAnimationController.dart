import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RideTextController extends GetxController with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slideAnimation;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: false);

    slideAnimation = Tween<Offset>(
      begin: const Offset(-1.5, 0), // start outside left
      end: const Offset(0.4, 0),
    ).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
