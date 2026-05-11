import 'dart:convert';

import 'package:flutter_plante_faetter/models/plant_reading.dart';
import 'package:http/http.dart' as http;

import '../models/plant.dart';

class BackendService {

  var plantReadingsUrl = 'http://10.176.210.220:8000/readings';
  var plantsUrl = 'http://10.176.210.220:8000/plants';
  var waterUrl = 'http://10.176.210.220:8000/waterings/latest/';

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

  Future<String> getLatestWaterTime(int plantId) async {
    final response = await http.get(Uri.parse(waterUrl + plantId.toString()));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      DateTime dateTime = DateTime.parse(data['time']);

      // Add 2 hours
      dateTime = dateTime.add(Duration(hours: 2));

      return "${dateTime.day.toString().padLeft(2, '0')}/"
          "${dateTime.month.toString().padLeft(2, '0')}/"
          "${dateTime.year} "
          "${dateTime.hour.toString().padLeft(2, '0')}:"
          "${dateTime.minute.toString().padLeft(2, '0')}:"
          "${dateTime.second.toString().padLeft(2, '0')}";
    } else {
      throw Exception('Failed to load time');
    }
  }
}