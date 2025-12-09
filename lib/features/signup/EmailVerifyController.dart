import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../common/animationsLoaders/AnimationLoaders.dart';
import '../../data/repositories/authentication.dart';
import '../../utils/PopUps/Loaders.dart';

class VerifyEmailController extends GetxController {
  VerifyEmailController get instance => Get.find();
  Timer? _timer;
  final remainingsecs = 0.obs;

  void startresendcooldown() {
    remainingsecs.value = 60;
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingsecs.value != 0) {
        remainingsecs.value--;
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void onInit() {
    sendemailverification();
    setautoredirecttimer(); //
  }

  sendemailverification() async {
    try {
      await AuthenticationRepository.instance.sendVerificationMail();
      Loaders.successsnackbar(
        title: "email is sent",
        message: 'check your mail and verify',
      );
      startresendcooldown();
    } catch (e) {
      Loaders.errorsnackbar(title: e.toString());
    }
  }

  setautoredirecttimer() {
    Timer.periodic(Duration(seconds: 1), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user?.emailVerified ?? false) {
        timer.cancel();
        Get.offAll(
          Animationloaders(
            text: 'Congratulations your mail is verified',
            animation: 'assets/images/Success.json',
            showaction: true,
            actiontext: "Continue-->",
            onaction: () {
              AuthenticationRepository.instance.ScreenDirect();
            },
          ),
        );
      }
    });
  }

  checkemailverification() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && user.emailVerified) {
      Get.offAll(
        Animationloaders(
          text: 'Congratulations your mail is verified',
          animation: 'assets/images/Success.json',
          showaction: true,
          actiontext: "Continue",
          onaction: () {
            AuthenticationRepository.instance.ScreenDirect();
          },
        ),
      );
    } else {
      if (user == null) {
        Loaders.warningSnackBar(title: "user is null");
      }
      if (!user!.emailVerified) {
        Loaders.warningSnackBar(title: "Email is not verified!!");
      }
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
