import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/screens/home_screen.dart';
import 'package:flutter_plante_faetter/services/backend_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerSingleton<BackendService>(BackendService());
}

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Plantefætter',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: .fromSeed(seedColor: Colors.green,),
      ),
      home: HomeScreen(),
    );
  }
}
