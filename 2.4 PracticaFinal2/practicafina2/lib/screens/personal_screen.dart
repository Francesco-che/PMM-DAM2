import 'package:flutter/material.dart';
import 'package:practicafina2/models/Persona.dart';

class PersonalScreen extends StatefulWidget{
  final Persona persona;
  
  const PersonalScreen({
    super.key, required this.persona
    });

  @override
  State<StatefulWidget> createState() => _PersonalScreenState();
}
class _PersonalScreenState extends State<PersonalScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Francesco - Edit Profile'), 
      ),
      body: Container(), // De momento vacío
    );
  }
}