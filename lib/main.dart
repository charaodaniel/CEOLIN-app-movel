import 'package:flutter/material.dart';
import 'package:myapp/screens/trip_history_screen.dart';
import 'package:myapp/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      home: const TripHistoryScreen(),
    );
  }
}
