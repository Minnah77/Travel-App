import 'package:flutter/material.dart';
import 'package:travel_app/screens/app_navigator.dart';
// import 'package:travel_app/screens/home_screen.dart';
// import 'package:travel_app/screens/profile_screen.dart';
// import 'package:travel_app/widgets/favorites_list_view.dart';

void main() {
  runApp(TravelApp());
}

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});
  @override
  Widget build(BuildContext context) {
    return AppNavigator();
  }
}
