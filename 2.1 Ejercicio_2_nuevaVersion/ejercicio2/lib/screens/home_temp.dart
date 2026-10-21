import 'package:flutter/material.dart';

class HomePageTemp extends StatelessWidget {
  HomePageTemp({super.key});

  final elements =['Element 1','Element 2','Element 3','Element 4'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,
        foregroundColor: Colors.white,
        title: Text("Compenents Temp"),
      ),
      body: ListView(
       children: _crearElementsCurt(),
     )
   );
 }
 /* List<Widget> _crearElements(){
   List<Widget> llista = [];
   for (String element in elements){
     final tempWidget = ListTile(
       title: Text(element)
     );
     llista..add(tempWidget)
           ..add(Divider());
   }
   return llista;
 } */

List<Widget> _crearElementsCurt(){
   // Amb aquest mètode volem emprar la funcionalitat Map de les llistes
   var widgets = elements.map((element) {
    return Column(
      children: [
        ListTile(
          title: Text(element),
          subtitle: Text("hola"),
          leading: Icon(Icons.screen_lock_landscape),
          trailing: Icon(Icons.arrow_forward_ios),
          onTap: () {},
        ),
      ],
    );
   });
  
   return widgets.toList();
 }


}

