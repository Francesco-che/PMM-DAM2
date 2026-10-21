import 'package:ejercicio2/routes/routes.dart';
import 'package:ejercicio2/screens/alert_page.dart';
import 'package:ejercicio2/screens/avatar_page.dart';
import 'package:ejercicio2/screens/home_page.dart';
import 'package:flutter/material.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 @override
 Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     title: 'Components',
    //  home: HomePage(),
    initialRoute: '/',
    routes:getRoutes(),
    onGenerateRoute: (RouteSettings settings) {
       print('Hem anat a: ${settings.name}');
       return MaterialPageRoute(
         builder: (BuildContext context) => AlertPage()
       );
     },


   );
 }
}