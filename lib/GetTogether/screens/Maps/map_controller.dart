import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';


class MapControllerX extends GetxController {
  final location = Location();
  final searchController = TextEditingController();

  var currentLocation = Rxn<LatLng>();
  var pickupLocation = Rxn<LatLng>();
  var destinationLocation = Rxn<LatLng>();
  var routes = <List<LatLng>>[].obs;
  var locationAvailable = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeLocation();
  }

  Future<void> _initializeLocation() async {
    if (!await _checkRequestPermission()) {
      locationAvailable.value = false;
      return;
    }
    location.onLocationChanged.listen((loc) {
      if (loc.latitude != null && loc.longitude != null) {
        currentLocation.value = LatLng(loc.latitude!, loc.longitude!);
        locationAvailable.value = true;
      }
    });
  }

  Future<bool> _checkRequestPermission() async {
    PermissionStatus permission = await location.hasPermission();
    if (permission == PermissionStatus.denied ||
        permission == PermissionStatus.deniedForever) {
      permission = await location.requestPermission();
      if (permission != PermissionStatus.granted) return false;
    }
    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return false;
    }
    return true;
  }

  Future<void> moveToCurrentLocation(Function(LatLng) moveMap) async {
    if (!await _checkRequestPermission()) {
      locationAvailable.value = false;
      Get.snackbar("Location Disabled",
          "Please enable location and grant permission",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    final loc = await location.getLocation();
    if (loc.latitude != null && loc.longitude != null) {
      final LatLng newLocation = LatLng(loc.latitude!, loc.longitude!);
      currentLocation.value = newLocation;
      locationAvailable.value = true;
      moveMap(newLocation);
    }
  }

  /// Handle tap on map to select pickup & destination
  void handleMapTap(LatLng latLng) {
    if (pickupLocation.value == null) {
      pickupLocation.value = latLng;
      Get.snackbar("Pickup Selected", "Pickup location has been set",
          snackPosition: SnackPosition.BOTTOM);
    } else if (destinationLocation.value == null) {
      destinationLocation.value = latLng;
      Get.snackbar("Destination Selected", "Fetching route...",
          snackPosition: SnackPosition.BOTTOM);
      fetchRoutes();
    } else {
      // Reset both if user taps third time
      pickupLocation.value = latLng;
      destinationLocation.value = null;
      routes.clear();
      Get.snackbar("Reset", "New pickup selected, choose destination again",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<List<Map<String, dynamic>>> fetchSuggestions(String query) async {
    if (query.isEmpty) return [];

    final url = Uri.parse(
      "https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5&countrycodes=in",
    );

    final response =
    await http.get(url, headers: {'User-Agent': 'gotogether-app/1.0 (your@email.com)'});

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      debugPrint("Error: ${response.statusCode}");
      return [];
    }
  }

  Future<void> fetchRoutes() async {
    if (pickupLocation.value == null || destinationLocation.value == null) return;

    final url = Uri.parse(
      "https://router.project-osrm.org/route/v1/driving/"
          "${pickupLocation.value!.longitude},${pickupLocation.value!.latitude};"
          "${destinationLocation.value!.longitude},${destinationLocation.value!.latitude}"
          "?overview=full&geometries=geojson&alternatives=false",
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List routesData = data['routes'];

      routes.clear();
      for (var r in routesData) {
        final coords = r['geometry']['coordinates'] as List;
        routes.add(coords.map((c) => LatLng(c[1], c[0])).toList());
      }
    } else {
      Get.snackbar("Error", "Failed to fetch route from server",
          snackPosition: SnackPosition.BOTTOM);
    }
  }
}
