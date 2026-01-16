import 'package:flutter/material.dart';
import 'package:tutotmap/src/app/app_root.dart';

class AppInit extends StatelessWidget {
  const AppInit({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SafeArea(child: AppRoot()));
  }
}
