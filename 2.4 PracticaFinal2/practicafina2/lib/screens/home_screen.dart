import 'package:flutter/material.dart';
import 'package:practicafina2/models/Persona.dart';
import 'package:practicafina2/screens/personal_screen.dart';
import 'package:practicafina2/screens/widget_screen.dart';
import 'package:practicafina2/widgets/profile_card.dart';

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
      body: Center(
        child: Column(
          children: [
            ProfileCard(persona1: persona1),
            ElevatedButton(
              onPressed: () async {
                final resultado = await Navigator.push( context, MaterialPageRoute(
                    builder: (context) => PersonalScreen(persona: persona1),
                  ),
                );

                if (resultado != null) {
                  setState(() {
                    persona1 = resultado;
                  });
                }
              },
              child: const Text('Edit Profile'),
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
      )
    );
  }
}
