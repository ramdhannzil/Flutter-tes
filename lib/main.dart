import 'package:flutter/material.dart';
import 'package:flutter_application_1/ulangan/splash_screen.dart';
import 'package:flutter_application_1/ulangan/home_page.dart';
import 'package:flutter_application_1/ulangan/detail_page.dart';
import 'package:flutter_application_1/ulangan/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple, // warna ungu utama
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, fontFamily: "Roboto", color: Colors.black87),
          bodyMedium: TextStyle(fontSize: 16, fontFamily: "Roboto", color: Colors.black54),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: "Roboto"),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomePage(),
        '/detail': (context) => const DetailPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}