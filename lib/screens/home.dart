import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

final List<Exam> exams = [
  Exam(
    subject: 'Дискретна математика',
    dateTime: DateTime(2026, 12, 7, 9, 0),
    rooms: ['АМФ ФИНКИ', 'Лаб 215'],
  ),
  Exam(
    subject: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 18, 10, 30),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subject: 'Компјутерски мрежи',
    dateTime: DateTime(2026, 12, 10, 12, 0),
    rooms: ['АМФ ТМФ'],
  ),
  Exam(
    subject: 'Оперативни системи',
    dateTime: DateTime(2026, 12, 21, 9, 0),
    rooms: ['Лаб 12', 'Лаб 13'],
  ),
  Exam(
    subject: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 15, 14, 0),
    rooms: ['Лаб 200АБ', 'Лаб 2'],
  ),
  Exam(
    subject: 'Мобилни информациски системи',
    dateTime: DateTime(2026, 12, 23, 11, 0),
    rooms: ['Лаб 3'],
  ),
  Exam(
    subject: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 12, 13, 30),
    rooms: ['АМФ ФИНКИ'],
  ),
  Exam(
    subject: 'Софтверско инженерство',
    dateTime: DateTime(2027, 1, 20, 8, 0),
    rooms: ['АМФ ТМФ', 'АМФ МФ'],
  ),
  Exam(
    subject: 'Машинско учење',
    dateTime: DateTime(2027, 1, 25, 10, 0),
    rooms: ['Лаб 12'],
  ),
  Exam(
    subject: 'Информациска безбедност',
    dateTime: DateTime(2027, 1, 22, 12, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 231286',
          style: TextStyle(fontSize: 19),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1B2A41),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(0, 12, 0, 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Вкупно испити', style: TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Badge(
              label: Text('${exams.length}'),
              backgroundColor: const Color(0xFF1B2A41),
              largeSize: 26,
              padding: const EdgeInsets.symmetric(horizontal: 9),
              textStyle: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}