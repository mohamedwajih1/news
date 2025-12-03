import 'package:flutter/material.dart';
import 'package:news/core/resources/assets_manager.dart';
import 'dart:async';

import 'package:news/core/resources/routes_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();


    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, RoutesManager.homeScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(height: 30),


            Expanded(
              child: Center(
                child: Image.asset(AssetsManager.Newslogo,

                  width: 250,
                ),
              ),
            ),

            /// اللوجو + سوبر فايسد
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: Column(
                children: [
                  Image.asset(
                    AssetsManager.routelogo,
                    width: 120,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Supervised by Mohamed Nabil",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
