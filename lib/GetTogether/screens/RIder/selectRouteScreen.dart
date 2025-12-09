// route_selection_map_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/controllers/mapcontrollerX.dart';
import 'package:latlong2/latlong.dart';

class RouteSelectionMapScreen extends StatelessWidget {
  final MapControllerX controller = Get.find<MapControllerX>();
  final MapController mapController = MapController();

  RouteSelectionMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // guard: ensure pickup/destination exist
    if (controller.pickupLocation.value == null ||
        controller.destinationLocation.value == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Pick a Route")),
        body: const Center(child: Text("Pickup or destination not set.")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Pick a Route")),
      body: Obx(() {
        // build polylines from controller.routes
        final polylines = controller.routes.asMap().entries.map((entry) {
          final i = entry.key;
          final route = entry.value;
          final points = List<LatLng>.from(route["points"] as List);

          return Polyline(
            points: points,
            strokeWidth: controller.highlightedIndex.value == i ? 6.0 : 4.0,
            color: controller.highlightedIndex.value == i
                ? Colors.blueAccent
                : Colors.grey.shade600,
          );
        }).toList();

        // calculate center - use pickup for initial, but try to center between points
        final LatLng center = controller.pickupLocation.value!;

        return Stack(
          children: [
            FlutterMap(
              mapController: mapController,
              options: MapOptions(
                onTap: center,
                crs: 10,
                onTap: (tapPos, latLng) {
                  // when user taps map, try to select nearest route
                  controller.handleRouteTap(latLng, thresholdMeters: 80);
                },
              ),
              children: [
                TileLayer(
                  urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                ),

                PolylineLayer(polylines: polylines),

                MarkerLayer(
                  markers: [
                    Marker(
                      point: controller.pickupLocation.value!,
                      width: 40,
                      height: 40,
                      builder: (_) =>
                      const Icon(Icons.location_on, color: Colors.green, size: 36),
                    ),
                    Marker(
                      point: controller.destinationLocation.value!,
                      width: 40,
                      height: 40,
                      builder: (_) =>
                      const Icon(Icons.flag, color: Colors.red, size: 36),
                    ),
                  ],
                ),
              ],
            ),

            // bottom info when route selected
            if (controller.selectedRoute.value != null)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 8)],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Selected Route",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(
                          "Distance: ${controller.selectedRoute.value!["distance"].toStringAsFixed(1)} km"),
                      Text(
                          "ETA: ${controller.selectedRoute.value!["duration"].toStringAsFixed(0)} mins"),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Get.snackbar("Confirmed", "Route confirmed");
                                Get.back(result: controller.selectedRoute.value);
                              },
                              child: const Text("Confirm Route"),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                            onPressed: () {
                              // deselect
                              controller.highlightedIndex.value = -1;
                              controller.selectedRoute.value = null;
                            },
                            child: const Text("Cancel"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}
