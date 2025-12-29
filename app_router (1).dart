import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/add_quiz_page.dart';
import 'package:myapp/quiz_detail_page.dart';
import 'package:myapp/registration_page.dart';
import 'package:myapp/student_grades_page.dart';
import 'package:myapp/teacher_page.dart';
import 'package:myapp/student_login_page.dart';
import 'package:myapp/student_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const RegistrationPage(),
    ),
    GoRoute(
      path: '/teacher',
      builder: (context, state) => const TeacherPage(),
    ),
    GoRoute(
      path: '/add_quiz',
      builder: (context, state) => const AddQuizPage(),
    ),
    GoRoute(
      path: '/quiz_detail/:title',
      builder: (context, state) {
        final title = state.pathParameters['title']!;
        return QuizDetailPage(quizTitle: title);
      },
    ),
    GoRoute(
      path: '/student_grades',
      builder: (context, state) => const StudentGradesPage(),
    ),
    GoRoute(
      path: '/student_login',
      builder: (context, state) => const StudentLoginPage(),
    ),
    GoRoute(
      path: '/student_page',
      builder: (context, state) => const StudentPage(),
    ),
  ],
  errorPageBuilder: (context, state) => MaterialPage(
    key: state.pageKey,
    child: Scaffold(
      body: Center(
        child: Text(
          'Halaman tidak ditemukan: ${state.error}',
          style: GoogleFonts.poppins(fontSize: 18, color: Colors.red),
        ),
      ),
    ),
  ),
);
