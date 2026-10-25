import 'package:ejercicio2/screens/alert_page_screen.dart';
import 'package:ejercicio2/screens/avatar_screen.dart';
import 'package:ejercicio2/screens/card_screen.dart';
import 'package:ejercicio2/screens/home_page.dart';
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
      routes: <String, WidgetBuilder>{
        '/': (BuildContext context) => const HomePage(),
        'alert': (BuildContext context) => const AlertPage(),
        'avatar': (BuildContext context) => const AvatarPage(),
        'card': (BuildContext context) => const CardScreen(),
      },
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