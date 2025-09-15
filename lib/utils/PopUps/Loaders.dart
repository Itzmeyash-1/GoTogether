import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Loaders{
  Loaders._();

  static warningSnackBar({required title,message=''}) {
    Get.snackbar(
      title, message,
      duration: Duration(seconds: 3),
      backgroundColor: Colors.orange,
      icon: Icon(Icons.warning_amber),
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      margin: EdgeInsets.all(20),
      shouldIconPulse: true,
      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 5),
      isDismissible: true,


    );
  }
  static errorsnackbar({required title,message=''}){
    Get.snackbar(
      title, message,
      duration: Duration(seconds: 5),
      backgroundColor: Colors.red,
      icon: Icon(Icons.error_outline),
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      margin: EdgeInsets.all(20),
      shouldIconPulse: true,



    );
  }
  static successsnackbar({required title,message=''}){
    Get.snackbar(
      title, message,
      duration: Duration(seconds: 3),
      backgroundColor: Colors.green,
      icon: Icon(Icons.check_circle_outline_outlined),
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      margin: EdgeInsets.all(20),
      shouldIconPulse: true,


    );

  }
}