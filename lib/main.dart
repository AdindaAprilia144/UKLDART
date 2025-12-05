import 'package:flutter/material.dart';
import 'package:ukl_dart/SPLASH/Splashscreen.dart';
import 'package:ukl_dart/VIEW/home_page.dart';
import 'package:ukl_dart/VIEW/login_page.dart';
import 'package:ukl_dart/VIEW/profile_page.dart';
import 'package:ukl_dart/VIEW/register_page.dart';
import 'package:ukl_dart/VIEW/timeline_page.dart';
import 'dart:html' as html;

void main() {
  html.window.location.hash = '/';
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF8B5A3C), 
        scaffoldBackgroundColor: Color(0xFFF3F7F5),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF8B5A3C),
          foregroundColor: Colors.white,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF8B5A3C),
          primary: Color(0xFF8B5A3C),
        ),
      ),
     initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginPage(),
        '/home': (context) => HomePage(),
        '/register': (context) => RegisterPage(),
        '/timeline': (context) => TimelinePage(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}
