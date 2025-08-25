import 'package:flutter/material.dart';
import 'package:wander_aura/screens/home_page.dart';
import 'package:wander_aura/screens/welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WanderAura',
      themeMode: _themeMode,

      // 🌞 Light Theme
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFD3BB9E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD3BB9E), // 👈 AppBar color
          foregroundColor: Colors.black, // 👈 Text & icons
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFD3BB9E), // 👈 BottomNav color
          selectedItemColor: Color(0xFF20523B), // active icon
          unselectedItemColor: Colors.black, // inactive icon
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF20523B)),
        useMaterial3: true,
      ),

      // 🌚 Dark Theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD3BB9E), // 👈 Same color as light
          foregroundColor: Colors.white, // 👈 Keep icons/text white
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFD3BB9E), // 👈 Same color as light
          selectedItemColor: Colors.white, // 👈 active icon white
          unselectedItemColor: Colors.white70, // 👈 inactive icon greyish white
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF20523B),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      home: WelcomeScreen(),
    );
  }
}
