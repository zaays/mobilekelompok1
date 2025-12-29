import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'quiz_data.dart'; // Impor data kuis

class QuizDetailPage extends StatelessWidget {
  final String quizTitle;

  const QuizDetailPage({super.key, required this.quizTitle});

  @override
  Widget build(BuildContext context) {
    // Mengambil daftar soal berdasarkan judul kuis
    final List<String>? questions = allQuizzesQuestions[quizTitle.toLowerCase()];

    return Scaffold(
      appBar: AppBar(
        title: Text(quizTitle, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF4A6CFF),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: questions != null && questions.isNotEmpty
          ? ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: questions.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      '${index + 1}. ${questions[index]}',
                      style: GoogleFonts.poppins(fontSize: 16),
                    ),
                  ),
                );
              },
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.assignment_turned_in_outlined, size: 80, color: Colors.black54),
                  const SizedBox(height: 20),
                  Text(
                    'Soal untuk kuis ini belum tersedia.',
                    style: GoogleFonts.poppins(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    quizTitle,
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF4A6CFF),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
    );
  }
}
