import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/Booking/RideBookingScreen.dart';
import 'package:gotogether/GetTogether/screens/TripTypeSelector.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class LottieFieldController extends GetxController {

  final pickFocus = FocusNode();
  final dropFocus = FocusNode();

  var pickupHasFocus = false.obs;
  var dropHasFocus = false.obs;

  final pickuploc=Rxn<String>();
  final drop=Rxn<String>();

  final pickupTextController = TextEditingController();
  final dropTextController = TextEditingController();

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

  Future<List<String>> fetchSuggestions(String query) async {
    if (query.isEmpty) return [];
    final encodedQuery = Uri.encodeComponent(query);
    final url =
        'https://nominatim.openstreetmap.org/search'
        '?q=$encodedQuery'
        '&format=json'
        '&addressdetails=1'
        '&countrycodes=in'
        '&limit=15'
        '&extratags=1';

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'User-Agent': 'gotogether/1.0 (yash938187@gmail.com)'
      }
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((item) => item['display_name'] as String).toList();
    } else {
      return [];
    }
  }

  void checkAndNavigate() {
    if (pickuploc.value != null && drop.value != null) {
      Future.delayed(const Duration(milliseconds: 300), () {
        showTripTypeSheet();
      });
    }
  }
  void showTripTypeSheet() {
    Get.bottomSheet(

      TripTypeSelector(
        onSelect: (String type) {
          // You can pass the chosen type to RideBookingScreen
          Get.back(); // Close sheet
          Get.to(() =>RideBookingScreen(), arguments: {'tripType': type});
        },
      ),
      isDismissible: false, // Prevent dismiss on tap outside
      enableDrag: false, // Prevent swipe-down dismissal
      backgroundColor:Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
    );
  }

  @override
  void onClose() {
    pickFocus.dispose();
    dropFocus.dispose();
    super.onClose();
  }
}

