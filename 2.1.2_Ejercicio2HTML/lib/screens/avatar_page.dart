import 'package:flutter/material.dart';

class AvatarPage extends StatelessWidget {
  const AvatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina Avatar'),
        actions:[
          CircleAvatar(
            backgroundImage: NetworkImage('https://www.w3schools.com/howto/img_avatar.png'),
          ),
          Container(
            padding: const EdgeInsets.only(right: 10),
          ),
          CircleAvatar(
            foregroundColor: Colors.white,
            backgroundColor: Colors.brown,
            child: const Text('JC'),
          )
        ]
      ),
      body: Center(
        child: FadeInImage(
          placeholder: const AssetImage('assets/jar-loading.gif'),
          image: const NetworkImage('https://www.w3schools.com/howto/img_avatar.png'),
          fadeInDuration: const Duration(milliseconds: 400),
        )
      )
    );
  }
}