import 'package:flutter/material.dart';

import '../components/bottom_nav_bar.dart';

import '../screens/home_screen.dart';
import '../screens/history_screen.dart';
import '../screens/statistics_screen.dart';
import '../screens/education_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {

  int selectedIndex = 0;

  final List<Widget> pages = [
    const HomeScreen(),
    const HistoryScreen(),
    const StatisticsScreen(),
    const EducationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavBar(
        currentIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}