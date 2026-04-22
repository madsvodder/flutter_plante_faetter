import 'dart:convert';

import 'package:flutter_plante_faetter/models/plant_reading.dart';
import 'package:http/http.dart' as http;

import '../models/plant.dart';

class BackendService {

  var plantReadingsUrl = 'http://10.176.210.220:5000/plantreadings';
  var plantsUrl = 'http://10.176.210.220:8000/plants';

  Future<List<Plant>> fetchPlants() async {
    final response = await http.get(Uri.parse(plantsUrl));

    if (response.statusCode == 200) {
      final List t = json.decode(response.body);
      final List<Plant> plants = t.map((item) => Plant.fromJson(item)).toList();
      return plants;
    } else {
      throw Exception('Failed to load plants');
    }
  }

  Future<List<PlantReading>> fetchPlantReadings() async {
    final response = await http.get(Uri.parse(plantReadingsUrl));

    if (response.statusCode == 200) {

      final List t = json.decode(response.body);
      final List<PlantReading> plantReadings = t.map((item) => PlantReading.fromJson(item)).toList();

      return plantReadings;

    } else {
      throw Exception('Failed to load plant readings');
    }
  }
}