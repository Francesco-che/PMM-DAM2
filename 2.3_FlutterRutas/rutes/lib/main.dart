import 'package:flutter/material.dart';
import 'package:rutes/screens/screens.dart';
void main () {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'myApp',
      home: PrimeraPantalla()
    );
  }
}