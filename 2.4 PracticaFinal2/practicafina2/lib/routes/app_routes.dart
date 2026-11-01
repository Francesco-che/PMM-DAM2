import 'package:flutter/material.dart';
import 'package:practicafina2/screens/widget_screen.dart';

Map<String, WidgetBuilder> getAppRoutes() {
  return {
    '/widgets': (BuildContext context) => const WidgetScreen(),
  };
}