import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/common/animationsLoaders/AnimationLoaders.dart';
class FullScreenLoaders{
  FullScreenLoaders._();

  static void openLoadingDailog(String text,String animation) {

    showDialog(

        context: Get.overlayContext!,
        barrierDismissible: false,
        builder: (_) {
          return PopScope(
              canPop: false,
              child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Animationloaders(text: text, animation: animation)
              )
          );
        });
  }
  static stopLoading(){
    Navigator.of(Get.overlayContext!).pop();
  }

}
