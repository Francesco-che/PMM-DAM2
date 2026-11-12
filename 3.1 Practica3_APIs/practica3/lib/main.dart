import 'package:flutter/material.dart';
import 'package:movies_app/providers/breeds_providers.dart';
import 'package:movies_app/screens/screens.dart';
import 'package:provider/provider.dart';

void main() => runApp(Appstate());

class Appstate extends StatelessWidget {
  const Appstate({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BreedsProvider(), lazy: false),
      ],
      child: MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Breeds App',
      initialRoute: 'home',
      routes: {
        'home': (BuildContext context) => HomeScreen(),
        'details': (BuildContext context) => DetailsScreen(),
      },
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 252, 247), // Cambia el fondo de todas las pantallas
        appBarTheme: const AppBarTheme(
          color: Colors.deepOrangeAccent,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
