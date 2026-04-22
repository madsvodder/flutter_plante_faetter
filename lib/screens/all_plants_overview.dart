import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/main.dart';
import 'package:flutter_plante_faetter/models/plant.dart';
import 'package:flutter_plante_faetter/screens/plant_overview.dart';
import 'package:flutter_plante_faetter/services/backend_service.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AllPlantsOverview extends StatefulWidget {
  const AllPlantsOverview({super.key});

  @override
  State<AllPlantsOverview> createState() => _AllPlantsOverviewState();
}

class _AllPlantsOverviewState extends State<AllPlantsOverview> {

  final BackendService _backendService = getIt<BackendService>();
  late List<Plant> _plants;

  bool _isLoading = true;

  Future<void> refreshPlants() async {
    _isLoading = true;
    _plants = await _backendService.fetchPlants();
    setState(() {
      _isLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: const Text('Plants Refreshed')
          )
      );
    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      refreshPlants();
    });
  }

  void navigateToPlant(Plant plant) {
    Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PlantOverview(plant: plant))
    );
  }

  @override
  Widget build(BuildContext context) {

    if(_isLoading) {
      return CircularProgressIndicator();
    } else {
      return RefreshIndicator(

        onRefresh: refreshPlants,

        child: ListView.builder(
            itemCount: _plants.length,
            itemBuilder: (BuildContext context, int index) {

              final plant = _plants[index];

              return Card(
                elevation: 4,
                child: ListTile(
                  title: Text(plant.plantName),
                  leading: const FaIcon(FontAwesomeIcons.seedling),
                  trailing: Text('Plant'),
                  onTap: () => navigateToPlant(plant)
                ),
              );
            }
        ),
      )
      ;
    }
  }
}
