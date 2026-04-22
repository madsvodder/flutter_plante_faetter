import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/screens/all_plants_overview.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Plante fætter'),
      ),
      body: AllPlantsOverview()
    );
  }
}
