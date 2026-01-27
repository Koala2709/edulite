import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class QuizQuestionScreen extends StatefulWidget {
  static const routeName = '/quiz_question';
  final int quizId;
  const QuizQuestionScreen({required this.quizId});

  @override
  State<QuizQuestionScreen> createState() => _QuizQuestionScreenState();
}

class _QuizQuestionScreenState extends State<QuizQuestionScreen> {
  int current = 0;
  List<int> answers = []; // chosen indices
  Timer? timer;
  int remainingSeconds = 0;

  void startTimer(int minutes) {
    if (minutes <= 0) return;
    remainingSeconds = minutes * 60;
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        remainingSeconds--;
        if (remainingSeconds <= 0) {
          timer?.cancel();
          _finishQuiz();
        }
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _finishQuiz() {
    final appState = Provider.of<AppState>(context, listen: false);
    final quiz = appState.getQuizById(widget.quizId);
    int score = 0;
    for (int i = 0; i < quiz.questions.length; i++) {
      if (i < answers.length && answers[i] == quiz.questions[i].answerIndex) score++;
    }
    Navigator.pushReplacementNamed(context, '/quiz_result', arguments: {'score': score, 'total': quiz.questions.length});
  }

  @override
  void initState() {
    super.initState();
    final appState = Provider.of<AppState>(context, listen: false);
    final quiz = appState.getQuizById(widget.quizId);
    answers = List<int>.filled(quiz.questions.length, -1);
    if (quiz.timeMinutes > 0) startTimer(quiz.timeMinutes);
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final quiz = appState.getQuizById(widget.quizId);
    final q = quiz.questions[current];

    String timerText() {
      if (quiz.timeMinutes <= 0) return "";
      final m = remainingSeconds ~/ 60;
      final s = remainingSeconds % 60;
      return "${m.toString().padLeft(2,'0')}:${s.toString().padLeft(2,'0')}";
    }

    return Scaffold(
      appBar: AppBar(title: Text("${quiz.title} (${current + 1}/${quiz.questions.length})")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (quiz.timeMinutes > 0) Align(alignment: Alignment.centerRight, child: Text("Waktu: ${timerText()}")),
          SizedBox(height: 8),
          Text(q.q, style: TextStyle(fontSize: 18)),
          SizedBox(height: 12),
          ...List.generate(q.options.length, (i) {
            return RadioListTile<int>(
              value: i,
              groupValue: answers[current],
              onChanged: (v) {
                setState(() {
                  answers[current] = v!;
                });
              },
              title: Text(q.options[i]),
            );
          }),
          Spacer(),
          Row(children: [
            if (current > 0) ElevatedButton(onPressed: () => setState(() => current--), child: Text("Sebelumnya")),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                if (current == quiz.questions.length - 1) {
                  // finish
                  timer?.cancel();
                  _finishQuiz();
                } else {
                  setState(() => current++);
                }
              },
              child: Text(current == quiz.questions.length - 1 ? "Selesai" : "Selanjutnya"),
            )
          ])
        ]),
      ),
    );
  }
}
