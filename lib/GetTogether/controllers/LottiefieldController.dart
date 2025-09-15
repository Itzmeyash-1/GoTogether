import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LottieFieldController extends GetxController {
  final pickFocus = FocusNode();
  final dropFocus = FocusNode();

  var pickupHasFocus = false.obs;
  var dropHasFocus = false.obs;

  @override
  void onInit() {
    super.onInit();

    pickFocus.addListener(() {
      pickupHasFocus.value = pickFocus.hasFocus;
    });

    dropFocus.addListener(() {
      dropHasFocus.value = dropFocus.hasFocus;
    });
  }

  @override
  void onClose() {
    pickFocus.dispose();
    dropFocus.dispose();
    super.onClose();
  }
}
