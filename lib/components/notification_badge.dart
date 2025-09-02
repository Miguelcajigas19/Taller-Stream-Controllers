import 'package:flutter/material.dart';

class NotificationBadge extends StatelessWidget {
  final int timeLeft;

  const NotificationBadge({super.key, required this.timeLeft});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 24,
      backgroundColor: timeLeft > 3 ? Colors.blue : Colors.red,
      child: Text(
        "$timeLeft",
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
