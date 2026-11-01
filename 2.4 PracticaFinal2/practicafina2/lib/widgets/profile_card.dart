import 'package:flutter/material.dart';
import 'package:practicafina2/models/Persona.dart';


class ProfileCard extends StatelessWidget {
  final Persona persona1;

  const ProfileCard({super.key, required this.persona1});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text.rich(
                      TextSpan(
                        text: 'Full Name: ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        children: [
                          TextSpan(text: '${persona1.firstName} ${persona1.lastName}', style: const TextStyle(fontWeight: FontWeight.normal)),
                        ],
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: 'Email: ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        children: [
                          TextSpan(text: persona1.emailAdress, style: const TextStyle(fontWeight: FontWeight.normal)),
                        ],
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: 'Birth Date: ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        children: [
                          TextSpan(text: persona1.dateOfBirth.toLocal().toString().split(' ')[0], style: const TextStyle(fontWeight: FontWeight.normal)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}