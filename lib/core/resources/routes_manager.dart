import 'package:flutter/material.dart';
import 'package:news/features/splash/splash_Screen.dart';
import 'package:provider/provider.dart';


import '../../features/home_screen/provider/home_provider.dart';


import '../../features/home_screen/home_screen.dart';

abstract class RoutesManager {
  static const String homeScreen = "/home";
  static const String splashScreen = "/splash";

  static Map<String, WidgetBuilder> routes = {

    splashScreen: (context) => const SplashScreen(),


    homeScreen: (context) => ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: const HomeScreen(),
    ),
  };
}
