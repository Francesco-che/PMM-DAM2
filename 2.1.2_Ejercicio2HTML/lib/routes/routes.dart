import 'package:flutter/material.dart';
import '../screens/alert_page_screen.dart';
import '../screens/animated_container_screen.dart';
import '../screens/avatar_page.dart';
import '../screens/card_screen.dart';
import '../screens/home_page.dart';
import '../screens/inputs_screen.dart';
import '../screens/listview_screen.dart';
import '../screens/slider_screen.dart';

Map<String, WidgetBuilder> getRoutes() {
  return <String, WidgetBuilder>{
    '/': (BuildContext context) => const HomePage(),
    'alert': (BuildContext context) => const AlertPage(),
    'avatar': (BuildContext context) => const AvatarPage(),
    'card': (BuildContext context) => const CardScreen(),
    'animatedContainer': (BuildContext context) => const AnimatedContainerScreen(),
    'inputs': (BuildContext context) => const InputsScreen(),
    'slider': (BuildContext context) => const SliderScreen(),
    'list': (BuildContext context) => const ListViewScreen(),
  };
}