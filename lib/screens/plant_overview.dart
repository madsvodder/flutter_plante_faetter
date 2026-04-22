import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/main.dart';
import 'package:flutter_plante_faetter/models/plant.dart';
import 'package:flutter_plante_faetter/models/plant_reading.dart';
import 'package:flutter_plante_faetter/services/backend_service.dart';

class PlantOverview extends StatefulWidget {
  const PlantOverview({super.key, required this.plant});

  final Plant plant;

  @override
  State<PlantOverview> createState() => _PlantOverviewState();
}

class _PlantOverviewState extends State<PlantOverview> {
  final BackendService _backendService = getIt<BackendService>();
  late final List<PlantReading> latestReadings;
  late final PlantReading latestReading;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      refreshPlant();
    });
  }

  void refreshPlant() async {
    latestReadings = await _backendService.fetchPlantReadings();
    setState(() {
      latestReading = latestReadings[0];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.plant.plantName),
      ),

      body: _isLoading ? CircularProgressIndicator() : Column(
        children: [
          valueCard(text: 'UV: 000000', icon: Icons.sunny),
          valueCard(text: 'Temperature: ${latestReading.temperature}', icon: Icons.thermostat_outlined),
          valueCard(text: 'Moisture: ${latestReading.moisture}', icon: Icons.water_drop_outlined),
        ],
      ),
    );
  }

  SizedBox valueCard({required String text, required IconData icon}) {
    return SizedBox(
        width: 150,
        height: 150,
        child: Card(
          color: Colors.blue,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Icon(icon),
                Text(text),
              ],
            ),
          ),
        ),
      );
  }
}
