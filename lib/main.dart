import 'package:flutter/material.dart';
import 'package:stream_controller/screens/counter_screen.dart';
import 'package:stream_controller/screens/notification_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Juego con StreamController',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CounterScreen(),
      routes: {
        "/notifications": (context) => const NotificationScreen(),
      },
    );
  }
}
