import 'package:flutter/material.dart';
import 'package:primer_app/screens/homePage.dart';

void main() {
  runApp(MiApp);
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget buildContext(context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contador',
      home: HomePage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
}