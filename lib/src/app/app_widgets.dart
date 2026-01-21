import 'package:flutter/material.dart';
import 'package:tutotmap/src/app/app_root.dart';
import 'package:tutotmap/src/feature/spash/splash_screen.dart';

class AppInit extends StatelessWidget {
  const AppInit({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,

      initialRoute: '/ ' ,
     routes: {
      '/ ':(context)=>SplashScreen(),
     },
      home: SafeArea(child: AppRoot()));
  }
}
