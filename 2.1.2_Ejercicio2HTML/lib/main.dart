import 'package:exercici_2_desde_cero/screens/alert_page_screen.dart';
import 'package:exercici_2_desde_cero/screens/animated_container_screen.dart';
import 'package:exercici_2_desde_cero/screens/avatar_page.dart';
import 'package:exercici_2_desde_cero/screens/card_screen.dart';
import 'package:exercici_2_desde_cero/screens/inputs_screen.dart';
import 'package:flutter/material.dart';
import 'package:exercici_2_desde_cero/screens/home_page.dart';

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
        'animatedContainer': (BuildContext context) => const AnimatedContainerScreen(),
        'inputs': (BuildContext context) => const InputsScreen(),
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