import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/Maps/map_controller.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:latlong2/latlong.dart';

class SearchBarWidget extends StatelessWidget {
  final Function(LatLng) onLocationSelected;

  const SearchBarWidget({super.key, required this.onLocationSelected});

  @override
  Widget build(BuildContext context) {
    final mapController = Get.find<MapControllerX>();

    return Material(
      elevation: 5,
      borderRadius: BorderRadius.circular(30),
      child: TypeAheadField<Map<String, dynamic>>(
        suggestionsCallback: (pattern) async {
          return await mapController.fetchSuggestions(pattern);
        },
        builder: (context, controller, focusNode) {
          return TextField(
            controller: mapController.searchController,
            focusNode: focusNode,
            decoration: InputDecoration(
              hintText: "Search location...",
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor:
              Helper.isdark(context) ? Colors.black : Colors.white,
              contentPadding:
              const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          );
        },
        itemBuilder: (context, suggestion) {
          return ListTile(
            leading: const Icon(Icons.location_on, color: Colors.red),
            title: Text(
              suggestion['display_name'],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
        onSelected: (suggestion) async {
          final lat = double.parse(suggestion['lat']);
          final lon = double.parse(suggestion['lon']);
          final LatLng selectedLoc = LatLng(lat, lon);

          mapController.searchController.text =
              suggestion['display_name'] ?? 'Selected location';
          onLocationSelected(selectedLoc);

          // Ask user whether to set as pickup or destination
          await showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Select Location Type"),
              content: const Text("Do you want to set this as Pickup or Destination?"),
              actions: [
                TextButton(
                  onPressed: () {
                    mapController.pickupLocation.value = selectedLoc;
                    mapController.routes.clear();
                    Navigator.pop(context);
                    Get.snackbar("Pickup Set", "Pickup location updated",
                        snackPosition: SnackPosition.BOTTOM);
                  },
                  child: const Text("Pickup"),
                ),
                TextButton(
                  onPressed: () {
                    mapController.destinationLocation.value = selectedLoc;
                    Navigator.pop(context);
                    Get.snackbar("Destination Set", "Fetching route...",
                        snackPosition: SnackPosition.BOTTOM);
                    mapController.fetchRoutes();
                  },
                  child: const Text("Destination"),
                ),
              ],
            ),
          );
        },
        loadingBuilder: (context) => const Padding(
          padding: EdgeInsets.all(8),
          child: Center(child: CircularProgressIndicator()),
        ),
        emptyBuilder: (context) => const Padding(
          padding: EdgeInsets.all(8),
          child: Text("No results found"),
        ),
      ),
    );
  }
}
