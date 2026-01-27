import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import 'quiz_question_screen.dart';

class QuizStartScreen extends StatelessWidget {
  static const routeName = '/quiz_start';
  final int? quizId; // Optional for backward compatibility
  const QuizStartScreen({this.quizId});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final quizzes = appState.quizzes;

    // Jika ada quizId, tampilkan detail kuis (old behavior)
    if (quizId != null) {
      final quiz = appState.getQuizById(quizId!);
      return Scaffold(
        appBar: AppBar(title: Text("Mulai: ${quiz.title}")),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(quiz.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("Jumlah soal: ${quiz.questions.length}"),
            SizedBox(height: 8),
            Text("Waktu: ${quiz.timeMinutes} menit"),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, QuizQuestionScreen.routeName, arguments: {'id': quiz.id}),
                child: Text("Mulai Kuis"),
              ),
            )
          ]),
        ),
      );
    }

    // Jika tidak ada quizId, tampilkan list semua kuis
    return Scaffold(
      appBar: AppBar(title: Text("Pilih Kuis")),
      body: quizzes.isEmpty
          ? Center(child: Text("Belum ada kuis"))
          : ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: quizzes.length,
              itemBuilder: (context, i) {
                final quiz = quizzes[i];
                return Card(
                  child: ListTile(
                    title: Text(quiz.title, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4),
                        Text("${quiz.questions.length} soal • ${quiz.timeMinutes} menit"),
                      ],
                    ),
                    trailing: Icon(Icons.arrow_forward),
                    onTap: () {
                      // Navigate ke detail kuis
                      Navigator.pushNamed(
                        context,
                        QuizStartScreen.routeName,
                        arguments: {'id': quiz.id},
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
