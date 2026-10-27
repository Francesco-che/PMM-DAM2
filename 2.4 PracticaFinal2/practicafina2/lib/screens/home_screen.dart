import 'package:flutter/material.dart';
import 'package:practicafina2/models/Persona.dart';
import 'package:practicafina2/screens/personal_screen.dart';
import 'package:practicafina2/screens/widget_screen.dart';

/*
  Esta clase usa StatefulWidget porque va a mostrar informacion actualizada de Personas.
  En el mismo enunciado se menciona que contendrá una Profile Card, que dice:
  "Displays updated information from the Persona object (full name, email address, and date of birth). 
  It will initially load with default values."

*/

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Persona persona1 = Persona(
    firstName: 'Lionel',
    lastName: 'Messi',
    emailAdress: 'leomessi@gmail.com',
    password: 'GOAT12345678',
    dateOfBirth: DateTime(1987, 6, 27),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DevProfile M3')),
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Nombre Completo: ${persona1.firstName} ${persona1.lastName}'),
                  Text('Correo Electrónico: ${persona1.emailAdress}'),
                  Text('Fecha de Nacimiento: ${persona1.dateOfBirth.toLocal()}'.split(' ')[0]),
                ],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              // 1. Navegar usando MaterialPageRoute y le pasas tu objeto persona1
              final resultado = await Navigator.push( context, MaterialPageRoute(
                  builder: (context) => PersonalScreen(persona: persona1),
                ),
              );

              // 2. Si vuelves guardando (resultado no es nulo), actualizas el estado
              if (resultado != null) {
                setState(() {
                  persona1 = resultado;
                });
              }
            },
            child: const Text('Edit Profile'), // <-- Te faltaba el texto del botón
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WidgetScreen(),
                ),
              );
            },
            child: const Text('Explore Widget Showcase'),
          ),
        ],
      )
    );
  }
}
