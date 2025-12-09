import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/Maps/map_controller.dart';
import 'package:gotogether/GetTogether/screens/Maps/search_bar.dart';
import 'package:latlong2/latlong.dart';

class Openstreetmap extends StatelessWidget {
  Openstreetmap({super.key});

  final mapControllerX = Get.put(MapControllerX());
  final map = MapController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Obx(() => FlutterMap(
            mapController: map,
            options: MapOptions(
              initialCenter:
              mapControllerX.currentLocation.value ?? LatLng(20.5937, 78.9629),
              initialZoom: 8,
              onTap: (tapPosition, latLng) {
                mapControllerX.handleMapTap(latLng);
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.gotogether.app',
                subdomains: ['a', 'b', 'c'],
              ),
              CurrentLocationLayer(
                alignPositionOnUpdate: AlignOnUpdate.always,
                style: LocationMarkerStyle(
                  marker: const DefaultLocationMarker(
                    child: Icon(Icons.navigation, color: Colors.white),
                  ),
                  markerSize: const Size(30, 30),
                  markerDirection: MarkerDirection.heading,
                ),
              ),
              // Pickup Marker
              if (mapControllerX.pickupLocation.value != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      width: 40,
                      height: 40,
                      point: mapControllerX.pickupLocation.value!,
                      child: const Icon(Icons.location_on,
                          color: Colors.green, size: 40),
                    ),
                  ],
                ),

              // Destination Marker
              if (mapControllerX.destinationLocation.value != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      width: 40,
                      height: 40,
                      point: mapControllerX.destinationLocation.value!,
                      child: const Icon(Icons.flag, color: Colors.red, size: 40),
                    ),
                  ],
                ),

              // Routes
              if (mapControllerX.routes.isNotEmpty)
                PolylineLayer(
                  polylines: mapControllerX.routes
                      .map((r) =>
                      Polyline(points: r, strokeWidth: 4, color: Colors.blue))
                      .toList(),
                ),
            ],
          )),

          /// Search Bar
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: SearchBarWidget(
              onLocationSelected: (loc) => map.move(loc, 14),
            ),
          ),

          /// Location button
          Positioned(
            right: 16,
            bottom: 25,
            child: Obx(() => FloatingActionButton(
              mini: true,
              heroTag: "locBtn",
              onPressed: () =>
                  mapControllerX.moveToCurrentLocation((loc) => map.move(loc, 19)),
              shape: const CircleBorder(),
              backgroundColor: Colors.black.withOpacity(0.7),
              child: Icon(Icons.my_location_outlined,
                  color: mapControllerX.locationAvailable.value
                      ? Colors.blue
                      : Colors.red),
            )),
          ),

          /// Back Button
          Positioned(
              left: 10,
              bottom: 25,
              child: FloatingActionButton(
                mini: true,
                onPressed: () => Get.back(),
                shape: const CircleBorder(),
                backgroundColor: Colors.black.withOpacity(0.7),
                child: const Icon(Icons.arrow_back),
              )),

          /// Info Box (Pickup / Destination status)
          Positioned(
            bottom: 100,
            left: 20,
            right: 20,
            child: Obx(() {
              String statusText = '';
              if (mapControllerX.pickupLocation.value == null) {
                statusText = "Tap on map to select Pickup location";
              } else if (mapControllerX.destinationLocation.value == null) {
                statusText = "Tap on map to select Destination location";
              } else {
                statusText = "Pickup & Destination selected";
              }

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  statusText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
