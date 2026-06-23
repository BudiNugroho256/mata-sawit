import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'navigation/bottom_nav_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('historyBox');

  runApp(const SawitAIApp());
}

class SawitAIApp extends StatelessWidget {
  const SawitAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'MataSawit',

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffFAF7F0),

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),

        useMaterial3: true,
      ),

      home: const BottomNavScreen(),
    );
  }
}