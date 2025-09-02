import 'package:flutter/material.dart';
import 'package:stream_controller/components/notification_badge.dart';
import 'package:stream_controller/components/notification_list.dart';
import 'package:stream_controller/services/notification_service.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final NotificationService _service = NotificationService();

  String? question;
  List<String> options = [];
  int timeLeft = 10;
  int current = 0;
  int total = 0;
  String feedback = "";

  @override
  void initState() {
    super.initState();
    _service.stream.listen((event) {
      setState(() {
        if (event.containsKey("question")) {
          question = event["question"];
          options = List<String>.from(event["options"]);
          timeLeft = event["timeLeft"];
          current = event["current"];
          total = event["total"];
        } else if (event.containsKey("gameOver")) {
          question = event["message"];
          options = [];
        } else if (event.containsKey("message")) {
          feedback = event["message"];
        }
      });
    });
    _service.startGame();
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Juego de Preguntas"),
        actions: [
          NotificationBadge(timeLeft: timeLeft),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: question == null
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Pregunta $current / $total",
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    question!,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  NotificationList(
                    options: options,
                    onSelect: (opt) => _service.checkAnswer(opt),
                  ),
                  const SizedBox(height: 20),
                  if (feedback.isNotEmpty)
                    Text(
                      feedback,
                      style: TextStyle(
                        fontSize: 18,
                        color: feedback.contains("Correcto")
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
