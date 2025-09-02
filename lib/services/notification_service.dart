import 'dart:async';

class NotificationService {
  final StreamController<Map<String, dynamic>> _controller =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get stream => _controller.stream;

  int _timeLeft = 10;
  int _currentIndex = 0;
  Timer? _timer;

  final List<Map<String, dynamic>> _questions = [
    {
      "question": "¿Capital de Francia?",
      "options": ["Madrid", "París", "Roma", "Berlín"],
      "answer": "París"
    },
    {
      "question": "¿2 + 2 = ?",
      "options": ["3", "4", "5", "22"],
      "answer": "4"
    },
    {
      "question": "¿Lenguaje de Flutter?",
      "options": ["Kotlin", "Swift", "Dart", "Java"],
      "answer": "Dart"
    },
  ];

  void startGame() {
    _currentIndex = 0;
    _startTimer();
    _sendQuestion();
  }

  void _startTimer() {
    _timeLeft = 10;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _timeLeft--;
      if (_timeLeft <= 0) {
        nextQuestion();
      } else {
        _sendQuestion();
      }
    });
  }

  void nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      _startTimer();
      _sendQuestion();
    } else {
      _controller.add({
        "gameOver": true,
        "message": "¡Juego terminado!",
      });
      _timer?.cancel();
    }
  }

  void checkAnswer(String selected) {
    if (selected == _questions[_currentIndex]["answer"]) {
      _controller.add({
        "correct": true,
        "message": "✅ Correcto",
      });
    } else {
      _controller.add({
        "correct": false,
        "message": "❌ Incorrecto",
      });
    }
    nextQuestion();
  }

  void _sendQuestion() {
    _controller.add({
      "question": _questions[_currentIndex]["question"],
      "options": _questions[_currentIndex]["options"],
      "timeLeft": _timeLeft,
      "current": _currentIndex + 1,
      "total": _questions.length,
    });
  }

  void dispose() {
    _timer?.cancel();
    _controller.close();
  }
}
