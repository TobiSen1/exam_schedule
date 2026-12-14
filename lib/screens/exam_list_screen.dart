import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(
      subjectName: 'Напредно програмирање',
      dateTime: DateTime(2026, 12, 5, 9, 0),
      rooms: ['Лаб 1', 'Лаб 2'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи',
      dateTime: DateTime(2026, 12, 10, 12, 0),
      rooms: ['Лаб 3'],
    ),
    Exam(
      subjectName: 'Криптографија',
      dateTime: DateTime(2026, 12, 12, 10, 30),
      rooms: ['Лаб 4'],
    ),
    Exam(
      subjectName: 'Мобилни информациски системи',
      dateTime: DateTime(2027, 1, 15, 9, 0),
      rooms: ['Лаб 1', 'Лаб 3'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2027, 1, 18, 11, 0),
      rooms: ['Амфитеатар 1'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2027, 1, 20, 12, 30),
      rooms: ['Лаб 2', 'Лаб 4'],
    ),
    Exam(
      subjectName: 'Софтверски квалитет и тестирање',
      dateTime: DateTime(2027, 1, 22, 10, 0),
      rooms: ['Лаб 1'],
    ),
    Exam(
      subjectName: 'Иновации во ИКТ',
      dateTime: DateTime(2027, 1, 25, 13, 0),
      rooms: ['Амфитеатар 2'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2027, 1, 27, 9, 30),
      rooms: ['Лаб 3', 'Лаб 4'],
    ),
    Exam(
      subjectName: 'Дизајн и архитектура на софтвер',
      dateTime: DateTime(2027, 1, 30, 11, 0),
      rooms: ['Лаб 2'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 231557'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];

          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ExamDetailsScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            heightFactor: 1,
            child: Chip(
              avatar: const Icon(Icons.event_note),
              label: Text(
                'Вкупно испити: ${exams.length}',
              ),
              backgroundColor: Colors.indigo.shade100,
            ),
          ),
        ),
      ),
    );
  }
}