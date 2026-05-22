import 'package:flutter/material.dart';

class Dzikir extends StatefulWidget {
  const Dzikir({super.key});

  @override
  State<Dzikir> createState() => _DzikirState();
}

class _DzikirState extends State<Dzikir> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Halaman Dzikir"))
    );
  }
}