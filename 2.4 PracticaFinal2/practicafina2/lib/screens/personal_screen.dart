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
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _dobController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: widget.persona.firstName);
    _lastNameController = TextEditingController(text: widget.persona.lastName);
    _emailController = TextEditingController(text: widget.persona.emailAdress);
    _passwordController = TextEditingController(text: widget.persona.password);
    
    _selectedDate = widget.persona.dateOfBirth;
    _dobController = TextEditingController(
      text: "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}"
    );
  }
  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _dobController.dispose();
    super.dispose();
  }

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