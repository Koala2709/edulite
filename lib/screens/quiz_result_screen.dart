import 'package:flutter/material.dart';

class QuizResultScreen extends StatelessWidget {
  static const routeName = '/quiz_result';
  final int score;
  final int total;

  const QuizResultScreen({required this.score, required this.total});

  @override
  Widget build(BuildContext context) {
    final percent = (score / total * 100).round();
    return Scaffold(
      appBar: AppBar(title: Text("Hasil Kuis")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          SizedBox(height: 20),
          Text("Skor: $score / $total", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text("Persentase: $percent%", style: TextStyle(fontSize: 18)),
          SizedBox(height: 24),
          Text(percent >= 70 ? "Bagus! Lanjutkan belajar." : "Coba ulang materi terkait."),
          Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false),
              child: Text("Kembali ke Dashboard"),
            ),
          )
        ]),
      ),
    );
  }
}
