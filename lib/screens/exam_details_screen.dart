import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final Duration remaining =
        exam.dateTime.difference(DateTime.now());

    final bool isPast = remaining.isNegative;

    final int days = remaining.inDays;
    final int hours = remaining.inHours % 24;

    final date =
        '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';

    final time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              exam.subjectName,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: const Text('Датум'),
                    subtitle: Text(date),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.access_time),
                    title: const Text('Време'),
                    subtitle: Text(time),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text('Простории'),
                    subtitle: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: isPast
                  ? Colors.red.shade50
                  : Colors.green.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      isPast ? Icons.event_busy : Icons.timer,
                      size: 40,
                      color: isPast ? Colors.red : Colors.green,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      isPast
                          ? 'Испитот е поминат'
                          : 'Преостанато време',
                      style: const TextStyle(fontSize: 18),
                    ),
                    if (!isPast)
                      Text(
                        '$days дена, $hours часа',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}