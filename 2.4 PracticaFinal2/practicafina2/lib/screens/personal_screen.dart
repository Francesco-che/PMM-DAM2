import 'package:flutter/material.dart';
import 'package:practicafina2/models/Persona.dart';

/* 
* Esta clase usa un StatefulWidget, porque en esta clase se edita el texto de la persona, se utiliza 
* TextEditingController, que permite controlar el texto que se muestra en los TextField y actualizarlo .
*/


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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [

              TextField(
                controller: _firstNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(gapPadding: 4.0)
                  ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: _lastNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),

              TextField(
                controller: _emailController,
                textCapitalization: TextCapitalization.words,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: _passwordController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder()),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              
              TextField(
                controller: _dobController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Date of Birth',
                  border: OutlineInputBorder()),
                readOnly: true,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (pickedDate != null) {
                    setState(() {
                      _selectedDate = pickedDate;
                      _dobController.text = "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}";
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    widget.persona.firstName = _firstNameController.text;
                    widget.persona.lastName = _lastNameController.text;
                    widget.persona.emailAdress = _emailController.text;
                    widget.persona.password = _passwordController.text;
                    widget.persona.dateOfBirth = _selectedDate;
                  });
                  Navigator.pop(context, widget.persona);
                },
                child: const Text('Save Changes'),
              ),
            ],
          )
      )
    ));
  }
}