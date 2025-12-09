import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gotogether/data/UserModel/citymodel.dart';


class CityController extends GetxController {
  var cities = <CityModel>[].obs;
  var isLoading = true.obs;


  @override
  void onReady() {
    super.onReady();
    loadCities();
  }



  Future<void> loadCities() async {
    try {
      print("🔄 Loading OSM India cities...");
      final data = await rootBundle.loadString('assets/data/osm-india-cities-towns.geojson');
      print("✅ File loaded: ${data.length} characters");

      final jsonResult = jsonDecode(data);
      final features = jsonResult['features'] as List;

      cities.value = features
          .map((e) => CityModel.fromJson(e))
          .where((c) => c.name.isNotEmpty)
          .toList();

      print("✅ Parsed ${cities.length} cities successfully.");
    } catch (e, stack) {
      print("❌ Error loading or parsing cities: $e");
      print(stack);
    } finally {
      isLoading.value = false;
    }
  }

  List<CityModel> getSuggestions(String query) {
    if (query.isEmpty) return [];
    return cities
        .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
        .take(20)
        .toList();
  }
}
