// select_locations_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/controllers/cityController.dart';
import 'package:gotogether/GetTogether/controllers/mapcontrollerX.dart';
import 'package:gotogether/GetTogether/screens/RIder/select_locations.dart';
import 'package:gotogether/GetTogether/widgets/rider/location_glasscard.dart';
import 'package:gotogether/data/UserModel/citymodel.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:lottie/lottie.dart';
import 'package:latlong2/latlong.dart';

class SelectLocationsScreen extends StatelessWidget {
  final CityController cityController = Get.put(CityController());
  final MapControllerX mapController = Get.put(MapControllerX());

  final TextEditingController sourceController = TextEditingController();
  final TextEditingController destinationController = TextEditingController();

  CityModel? sourceCity;
  CityModel? destinationCity;

  SelectLocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: Helper.isdark(context) ? 0.35 : 1,
              child: Lottie.asset(
                "assets/images/Car revolving animation.json",
                fit: BoxFit.cover,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Obx(() {
              if (cityController.cities.isEmpty) {
                return const Center(
                  child: Text(
                    "No city data found 😢",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                );
              }

              return ListView(
                children: [
                  const SizedBox(height: 120),

                  LocationGlasscard(
                    title: "Source City",
                    controller: sourceController,
                    icon: Icons.location_on_outlined,
                    suggestionsCallback: (pattern) =>
                        cityController.getSuggestions(pattern),
                    onSelected: (CityModel suggestion) {
                      sourceCity = suggestion;
                      sourceController.text = suggestion.name;
                    },
                  ),

                  const SizedBox(height: 25),

                  LocationGlasscard(
                    title: "Destination City",
                    controller: destinationController,
                    icon: Icons.flag_outlined,
                    suggestionsCallback: (pattern) =>
                        cityController.getSuggestions(pattern),
                    onSelected: (CityModel suggestion) {
                      destinationCity = suggestion;
                      destinationController.text = suggestion.name;
                    },
                  ),

                  const SizedBox(height: 40),

                  Center(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (sourceCity == null || destinationCity == null) {
                          Get.snackbar("Warning",
                              "Please select both cities from the suggestions.",
                              backgroundColor: Colors.redAccent,
                              colorText: Colors.white);
                          return;
                        }

                        mapController.pickupLocation.value = LatLng(
                            sourceCity!.latitude, sourceCity!.longitude);

                        mapController.destinationLocation.value = LatLng(
                            destinationCity!.latitude,
                            destinationCity!.longitude);

                        await mapController.fetchRoutes();

                        if (mapController.routes.isEmpty) {
                          Get.snackbar("Error", "Could not load routes");
                          return;
                        }


                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.5),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 16),
                      ),
                      child: const Text(
                        "Show Routes on Map >",
                        style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
