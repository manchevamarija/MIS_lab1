
import 'package:flutter/material.dart';
import '../models/exam.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  // Presmetka na preostanatoto vreme do ispitot
  String _remainingTime(DateTime examDate) {
    final difference = examDate.difference(DateTime.now());

    if (difference.isNegative) {
      return '0 дена, 0 часа';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final date = exam.dateTime;
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text('Detali za ispit'),
        backgroundColor: const Color(0xFF1B2A41),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: Colors.white,
          elevation: 1,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subject,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B2A41),
                  ),
                ),

                const Divider(height: 32),

                _buildRow(
                  Icons.calendar_today,
                  'Datum',
                  '${date.day}.${date.month}.${date.year}',
                ),

                _buildRow(
                  Icons.access_time,
                  'Vreme',
                  '$hour:$minute',
                ),

                _buildRow(
                  Icons.location_on_outlined,
                  'Prostorii',
                  exam.rooms.join(', '),
                ),

                // Preostanato vreme do ispitot
                const Divider(height: 32),

                _buildRow(
                  Icons.hourglass_bottom,
                  'Preostanato vreme',
                  _remainingTime(date),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[700]),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: TextStyle(color: Colors.grey[700]),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
