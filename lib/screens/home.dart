import '../models/exam.dart';
import 'package:flutter/material.dart';
import '../widgets/exam_card.dart';

final List<Exam> exams = [
  Exam(
    subject: 'Diskretna matematika',
    dateTime: DateTime(2026, 12, 7, 9, 0),
    rooms: ['AMF FINKI', 'Lab 1'],
  ),
  Exam(
    subject: 'Bazi na podatoci',
    dateTime: DateTime(2026, 12, 18, 10, 30),
    rooms: ['Lab 2', 'Lab 3'],
  ),
  Exam(
    subject: 'Kompjuterski mrezhi',
    dateTime: DateTime(2026, 12, 10, 12, 0),
    rooms: ['AMF TMF'],
  ),
  Exam(
    subject: 'Operativni sistemi',
    dateTime: DateTime(2026, 12, 21, 9, 0),
    rooms: ['Lab 12', 'Lab 13'],
  ),
  Exam(
    subject: 'Veb programiranje',
    dateTime: DateTime(2027, 1, 15, 14, 0),
    rooms: ['Lab 1', 'Lab 2'],
  ),
  Exam(
    subject: 'Mobilni informaciski sistemi',
    dateTime: DateTime(2026, 12, 23, 11, 0),
    rooms: ['Lab 3'],
  ),
  Exam(
    subject: 'Veshtachka inteligencija',
    dateTime: DateTime(2027, 1, 12, 13, 30),
    rooms: ['AMF FINKI'],
  ),
  Exam(
    subject: 'Softversko inzhenerstvo',
    dateTime: DateTime(2027, 1, 20, 8, 0),
    rooms: ['AMF TMF', 'AMF MF'],
  ),
  Exam(
    subject: 'Mashinsko uchenje',
    dateTime: DateTime(2027, 1, 25, 10, 0),
    rooms: ['Lab 12'],
  ),
  Exam(
    subject: 'Informaciska bezbednost',
    dateTime: DateTime(2027, 1, 22, 12, 0),
    rooms: ['Lab 2', 'Lab 3'],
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
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 231286',
          style: TextStyle(fontSize: 19),
        ),
        backgroundColor: const Color(0xFF1B2A41),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
      ),

      // Footer so vkupniot broj na ispiti
      bottomNavigationBar: SafeArea(
        child: Container(
          color: Colors.grey[100],
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Vkupno ispiti',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(width: 8),
              Badge(
                label: Text('${exams.length}'),
                backgroundColor: const Color(0xFF1B2A41),
                largeSize: 24,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
