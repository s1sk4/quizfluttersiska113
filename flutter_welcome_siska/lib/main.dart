import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Welcome Fatimaa'),
          backgroundColor: Colors.pinkAccent,
        ), 
        body: Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}