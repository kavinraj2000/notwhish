
import 'package:flutter/material.dart';
import 'package:notewish/src/presentaion/screens/home/view/desktop/homepage_desktop_view.dart';

class DailyRoutineApp extends StatelessWidget {
  const DailyRoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Routine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Georgia',
        scaffoldBackgroundColor: const Color(0xFFF5F0EA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8C9A0),
          background: const Color(0xFFF5F0EA),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}