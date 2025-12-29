import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/quiz_data.dart';

class StudentPage extends StatelessWidget {
  const StudentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final quizTitles = allQuizzesQuestions.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Kuis'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        itemCount: quizTitles.length,
        itemBuilder: (context, index) {
          final title = quizTitles[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(title),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: () {
                context.go('/quiz_detail/$title');
              },
            ),
          );
        },
      ),
    );
  }
}
