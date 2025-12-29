import 'package:flutter/material.dart';

class Student {
  final String name;
  final String photoUrl;
  final Map<String, int> grades;

  Student({required this.name, required this.photoUrl, required this.grades});
}

final List<Student> studentList = [
  Student(
    name: 'Andi Saputra',
    photoUrl: 'https://i.pravatar.cc/150?img=1',
    grades: {
      'Matematika': 85,
      'IPA': 90,
      'PPKn': 88,
      'IPS': 82,
      'Bahasa Indonesia': 95,
      'Bahasa Inggris': 89,
    },
  ),
  Student(
    name: 'Bunga Citra',
    photoUrl: 'https://i.pravatar.cc/150?img=2',
    grades: {
      'Matematika': 92,
      'IPA': 88,
      'PPKn': 90,
      'IPS': 91,
      'Bahasa Indonesia': 86,
      'Bahasa Inggris': 94,
    },
  ),
  Student(
    name: 'Candra Wijaya',
    photoUrl: 'https://i.pravatar.cc/150?img=3',
    grades: {
      'Matematika': 78,
      'IPA': 82,
      'PPKn': 80,
      'IPS': 75,
      'Bahasa Indonesia': 81,
      'Bahasa Inggris': 79,
    },
  ),
  Student(
    name: 'Dewi Lestari',
    photoUrl: 'https://i.pravatar.cc/150?img=4',
    grades: {
      'Matematika': 95,
      'IPA': 96,
      'PPKn': 94,
      'IPS': 97,
      'Bahasa Indonesia': 92,
      'Bahasa Inggris': 98,
    },
  ),
  Student(
    name: 'Eko Prasetyo',
    photoUrl: 'https://i.pravatar.cc/150?img=5',
    grades: {
      'Matematika': 81,
      'IPA': 79,
      'PPKn': 85,
      'IPS': 80,
      'Bahasa Indonesia': 84,
      'Bahasa Inggris': 82,
    },
  ),
];
