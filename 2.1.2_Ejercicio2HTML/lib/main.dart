import 'routes/routes.dart';
import 'screens/alert_page_screen.dart';
import 'package:flutter/material.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Components',
      initialRoute: '/',
      routes: getRoutes(),
      // Se ejecuta si el usuario intenta ir a una ruta que NO está definida arriba
      onGenerateRoute: (RouteSettings settings) {
        print('Navegando a ruta no definida: ${settings.name}');
        return MaterialPageRoute(
          builder: (BuildContext context) => const AlertPage(), // Redirige a AlertPage por defecto
        );
      },
    );
  }
}