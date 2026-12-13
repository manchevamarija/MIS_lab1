
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final date = exam.dateTime;
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    final bool isPast = date.isBefore(DateTime.now());

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: exam);
      },
      child: Card(
        color: isPast ? Colors.grey[300] : Colors.white,
        elevation: 1,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isPast ? Colors.grey[600] : const Color(0xFF1B2A41),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 18),
                  const SizedBox(width: 8),
                  Text('${date.day}.${date.month}.${date.year}'),
                  const SizedBox(width: 20),
                  const Icon(Icons.access_time, size: 18),
                  const SizedBox(width: 8),
                  Text('$hour:$minute'),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
