import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/main.dart';
import 'package:flutter_plante_faetter/models/plant.dart';
import 'package:flutter_plante_faetter/models/plant_reading.dart';
import 'package:flutter_plante_faetter/services/backend_service.dart';
import 'package:flutter_svg/svg.dart';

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

  Future<void> refreshPlant() async {
    setState(() {
      _isLoading = true;
    });

    try {
      latestReadings = await _backendService.fetchPlantReadings();

      setState(() {
        latestReading = latestReadings[0];
        _isLoading = false;
      });
    } catch (e) {
      print(e);

      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.plant.plantName)),

      body: _isLoading
          ? CircularProgressIndicator()
          : RefreshIndicator(
              onRefresh: () async {
                await refreshPlant();
              },

              child: ListView(
                children: [
                  Column(
                    children: [
                      valueCard(
                        text: 'Temperature',
                        value: latestReading.temperature.toString(),
                        icon: Icon(Icons.thermostat_outlined),
                      ),
                      valueCard(
                        text: 'Moisture',
                        value: latestReading.moisture.toString(),
                        icon: Icon(Icons.water_drop_outlined),
                      ),
                      valueCard(
                        text: 'PH',
                        value: latestReading.ph.toString(),
                        icon: SvgPicture.asset(
                          'assets/water_ph.svg',
                          width: 28,
                          height: 28,
                          colorFilter: const ColorFilter.mode(
                            Colors.black,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }

  SizedBox valueCard({
    required String text,
    required String value,
    required Widget icon,
  }) {
    return SizedBox(
      width: 150,
      height: 150,
      child: Card(
        color: Colors.blue,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: .spaceEvenly,
            children: [
              icon,
              Text(value, style: TextStyle(fontSize: 28)),
              Text(text),
            ],
          ),
        ),
      ),
    );
  }
}
