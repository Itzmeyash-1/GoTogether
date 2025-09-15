import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'PopUps/Loaders.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final connection = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> connectionstate;
  final Rx<ConnectivityResult> status = ConnectivityResult.none.obs;
  @override
  void onInit() {
    connectionstate = connection.onConnectivityChanged.listen(
      _updateconnection,
    );
  }

  Future<bool> isconnected() async {
    try {
      if (status.value == ConnectivityResult.none) {
        return false;
      } else {
        return true;
      }
    } catch (e) {
      return false;
    }
  }

  Future<void> _updateconnection(List<ConnectivityResult> result) async {
    status.value = result.isNotEmpty ? result.first : ConnectivityResult.none;
    if (status.value == ConnectivityResult.none) {
      Get.snackbar(
          "Check Your Internet Connection", "",
          snackPosition: SnackPosition.BOTTOM,
          icon: Icon(Icons.network_check,color: Colors.redAccent,),
          snackStyle: SnackStyle.FLOATING,
        colorText: Colors.teal,


      );

    }
  }

  @override
  void onClose() {
    super.onClose();
    connectionstate.cancel();
  }
}