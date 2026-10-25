
import 'package:ejercicio2/screens/alert_page_screen.dart';
import 'package:ejercicio2/screens/avatar_screen.dart';
import 'package:ejercicio2/screens/home_page.dart';
import 'package:flutter/material.dart';


final rutes = <String, WidgetBuilder>{
       '/'         : (BuildContext context) => HomePage(),
       'alert'     : (BuildContext context) => AlertPage(),
       'avatar'    : (BuildContext context) => AvatarPage(),
     };

Map<String, WidgetBuilder> getRoutes(){
 return <String, WidgetBuilder>{
       '/'         : (BuildContext context) => HomePage(),
       'alert'     : (BuildContext context) => AlertPage(),
       'avatar'    : (BuildContext context) => AvatarPage(),
     };
}

