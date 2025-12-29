import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class AddQuizPage extends StatelessWidget {
  const AddQuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> quizzes = [
      'Kuis Matematika',
      'Kuis IPA',
      'Kuis PPKn',
      'Kuis IPS',
      'Kuis Bahasa Indonesia',
      'Kuis Bahasa Inggris',
    ];

    final List<IconData> icons = [
      Icons.calculate,
      Icons.science,
      Icons.flag,
      Icons.public,
      Icons.book,
      Icons.language,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah Kuis', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF4A6CFF),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemCount: quizzes.length,
        itemBuilder: (context, index) {
          return _buildQuizCard(context, quizzes[index], icons[index]);
        },
      ),
    );
  }

  Widget _buildQuizCard(BuildContext context, String title, IconData icon) {
    return InkWell(
      onTap: () {
        final pathTitle = title.toLowerCase().replaceAll(' ', ' ');
        context.push('/quiz_detail/$pathTitle');
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: const Color(0xFF4A6CFF)),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
