import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/main.dart';
import 'package:flutter_plante_faetter/models/plant.dart';
import 'package:flutter_plante_faetter/models/plant_reading.dart';
import 'package:flutter_plante_faetter/services/backend_service.dart';
import 'package:flutter_plante_faetter/services/plant_checker.dart';
import 'package:flutter_svg/svg.dart';

class PlantOverview extends StatefulWidget {
  const PlantOverview({super.key, required this.plant});

  final Plant plant;

  @override
  State<PlantOverview> createState() => _PlantOverviewState();
}

class _PlantOverviewState extends State<PlantOverview> {
  final BackendService _backendService = getIt<BackendService>();
  List<PlantReading> latestReadings = [];
  PlantReading? latestReading;
  late String latestWaterTime = "N/A";
  List<PlantMessage> plantMessages = [];
  String plantStatus = "N/A";

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      refreshPlant();
    });
  }

  Future<void> refreshPlant() async {
    setState(() => _isLoading = true);

    try {
      final readings = await _backendService.fetchPlantReadings();
      final waterTime = await _backendService.getLatestWaterTime(
        widget.plant.id,
      );

      setState(() {
        latestReadings = readings;
        latestReading = readings.isNotEmpty ? readings.last : null;
        latestWaterTime = waterTime;
        if (latestReading != null) {
          plantMessages = PlantChecker.getMessages(latestReading!);
          plantStatus = PlantChecker.getStatus(latestReading!);
        }
        _isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.plant.plantName)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : latestReading == null
          ? const Center(child: Text('No data available'))
          : RefreshIndicator(
              onRefresh: refreshPlant,
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  // Status card
                  Card(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        plantStatus,
                        style: Theme.of(context).textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),

                  // Message list
                  ...plantMessages.map((msg) => _messageRow(msg)),
                  SizedBox(height: 16),

                  // Value cards
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      valueCard(
                        text: 'Last watered',
                        value: latestWaterTime,
                        icon: const Icon(Icons.punch_clock_rounded),
                      ),
                      valueCard(
                        text: 'Temperature',
                        value: latestReading!.temperature ?? 'N/A',
                        icon: const Icon(Icons.thermostat_outlined),
                      ),
                      valueCard(
                        text: 'Moisture',
                        value: latestReading!.moisture,
                        icon: const Icon(Icons.water_drop_outlined),
                      ),
                      valueCard(
                        text: 'PH',
                        value: latestReading!.ph ?? 'N/A',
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

  Widget _messageRow(PlantMessage msg) {
    final color = switch (msg.level) {
      MessageLevel.ok => Colors.green,
      MessageLevel.warning => Colors.orange,
      MessageLevel.critical => Colors.red,
    };

    final icon = switch (msg.level) {
      MessageLevel.ok => Icons.check_circle_outline,
      MessageLevel.warning => Icons.warning_amber_outlined,
      MessageLevel.critical => Icons.error_outline,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(msg.text)),
        ],
      ),
    );
  }

  SizedBox valueCard({
    required String text,
    required String value,
    required Widget icon,
  }) {
    return SizedBox(
      width: 180,
      height: 170,
      child: Card(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              icon,
              AutoSizeText(value, style: const TextStyle(fontSize: 28)),
              AutoSizeText(text, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
