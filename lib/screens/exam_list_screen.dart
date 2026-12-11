import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key, required this.indexNumber});

  final String indexNumber;

  static final List<Exam> exams = [
    Exam(
      subjectName: 'Мобилни информациски системи',
      dateTime: DateTime(2026, 1, 20, 9, 0),
      rooms: ['Лаб 117', 'Лаб 200АБ'],
    ),
    Exam(
      subjectName:
          'Имплементација на софтверски системи со слободен и отворен код',
      dateTime: DateTime(2026, 2, 12, 11, 30),
      rooms: ['Лаб 215'],
    ),
    Exam(
      subjectName: 'Веб базирани системи',
      dateTime: DateTime(2026, 3, 18, 13, 0),
      rooms: ['Лаб 2', 'Лаб 3'],
    ),
    Exam(
      subjectName: 'Обработка на природни јазици',
      dateTime: DateTime(2026, 5, 9, 10, 0),
      rooms: ['Барака 3.1', 'Барака 3.2'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2026, 6, 23, 9, 30),
      rooms: ['Лаб 117'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи и безбедност',
      dateTime: DateTime(2026, 8, 15, 12, 0),
      rooms: ['Лаб 215', 'Лаб 200АБ'],
    ),
    Exam(
      subjectName: 'Алгоритми и податочни структури',
      dateTime: DateTime(2026, 9, 28, 10, 30),
      rooms: ['Лаб 200В', 'Лаб 13'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2026, 12, 12, 9, 0),
      rooms: ['Лаб 215', 'Лаб. 117'],
    ),
    Exam(
      subjectName: 'Машинско учење',
      dateTime: DateTime(2026, 12, 22, 12, 30),
      rooms: ['Лаб 200В'],
    ),
    Exam(
      subjectName: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 1, 14, 10, 0),
      rooms: ['Лаб 12', 'Лаб 13'],
    ),
    Exam(
      subjectName: 'Дистрибуирани системи',
      dateTime: DateTime(2027, 2, 5, 11, 0),
      rooms: ['Лаб 117'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2027, 2, 25, 13, 30),
      rooms: ['Лаб 200АБ', 'Лаб 215'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((first, second) => first.dateTime.compareTo(second.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Распоред за испити - $indexNumber',
          style: const TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 8),
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];
                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ExamDetailScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF89CFF0),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF89CFF0).withValues(alpha: 0.28),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.quiz_outlined, color: Color(0xFF315E7D)),
                  const SizedBox(width: 8),
                  Text(
                    'Вкупно испити: ${sortedExams.length}',
                    style: const TextStyle(
                      color: Color(0xFF315E7D),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
