import 'package:flutter/material.dart';
import 'package:noteapp/pages/home_page.dart';
import 'package:noteapp/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
       theme: AppTheme.light,
      home: Homepage(),
    );
  }
}


