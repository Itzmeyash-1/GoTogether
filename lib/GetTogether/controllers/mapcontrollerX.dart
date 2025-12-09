// mapcontrollerX.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

class MapControllerX extends GetxController {
  final location = Location();

  var currentLocation = Rxn<LatLng>();
  var pickupLocation = Rxn<LatLng>();
  var destinationLocation = Rxn<LatLng>();

  /// Each route contains: points, distance, duration, summary
  var routes = <Map<String, dynamic>>[].obs;

  var selectedRoute = Rxn<Map<String, dynamic>>();
  var highlightedIndex = (-1).obs;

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
      Get.snackbar("Location Disabled", "Please enable location permissions",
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

  /// Select a route visually on the map
  void selectRoute(int index) {
    if (index < 0 || index >= routes.length) return;
    highlightedIndex.value = index;
    selectedRoute.value = routes[index];
  }

  /// Find nearest route index to tapped point; select if within threshold (meters)
  void handleRouteTap(LatLng tappedPoint, {double thresholdMeters = 80}) {
    if (routes.isEmpty) return;

    final Distance dist = const Distance();
    int bestIndex = -1;
    double bestDist = double.infinity;

    for (int i = 0; i < routes.length; i++) {
      final List<LatLng> pts = List<LatLng>.from(routes[i]["points"] as List);

      // compute min distance to any vertex (fast)
      for (final p in pts) {
        final double d = dist.as(LengthUnit.Meter, tappedPoint, p);
        if (d < bestDist) {
          bestDist = d;
          bestIndex = i;
        }
      }
    }

    // If nearest route's closest point is within threshold, select it
    if (bestIndex != -1 && bestDist <= thresholdMeters) {
      selectRoute(bestIndex);
      Get.snackbar("Route Selected", "Selected route ${bestIndex + 1}",
          snackPosition: SnackPosition.BOTTOM);
    } else {
      // optional: if tap wasn't close to any route, deselect
      highlightedIndex.value = -1;
      selectedRoute.value = null;
      Get.snackbar("Tap missed", "Tap closer to a drawn route to select it",
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Fetch OSRM alternative routes
  Future<void> fetchRoutes() async {
    if (pickupLocation.value == null || destinationLocation.value == null)
      return;

    final url = Uri.parse(
      "https://router.project-osrm.org/route/v1/driving/"
          "${pickupLocation.value!.longitude},${pickupLocation.value!.latitude};"
          "${destinationLocation.value!.longitude},${destinationLocation.value!.latitude}"
          "?overview=full&geometries=geojson&alternatives=true",
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List routesData = data["routes"];

      routes.clear();
      highlightedIndex.value = -1;
      selectedRoute.value = null;

      for (var r in routesData) {
        final coords = r["geometry"]["coordinates"] as List;

        routes.add({
          "points": coords.map((c) => LatLng(c[1], c[0])).toList(),
          "distance": r["distance"] / 1000,
          "duration": r["duration"] / 60,
          "summary": r["legs"][0]["summary"] ?? "",
        });
      }
    } else {
      Get.snackbar("Error", "Failed to fetch route");
    }
  }
}
