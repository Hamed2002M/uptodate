import 'package:flutter/material.dart';
import 'package:ptow/Pages/Login_Page.dart';
import 'package:ptow/Pages/SignUp_Page.dart';

void main() {
  runApp(MyApp());
}

String token = "";
String url = "http://10.0.2.2:8000/api";

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  // طريقة للوصول لـ toggle من أي مكان
  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dr.You',
      theme: ThemeData.light().copyWith(
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF3F6FA),
      ),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: Login_Page(),
    );
  }
}
