import 'package:flutter/material.dart';
import 'exam.dart';
import 'package:intl/intl.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String timeUntilExam() {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);

    if (diff.isNegative) return "Испитот е поминат.";

    final days = diff.inDays;
    final hours = diff.inHours % 24;

    return "$days дена, $hours часа";
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('dd.MM.yyyy HH:mm').format(exam.dateTime);

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName, style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subjectName,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(children: [
                  const Icon(Icons.calendar_today),
                  const SizedBox(width: 6),
                  Text("Датум и време: $formattedDate"),
                ]),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.location_on),
                  const SizedBox(width: 6),
                  Text("Просторија: ${exam.rooms.join(", ")}"),
                ]),
                const Divider(height: 30),
                Text(
                  "Преостанато време до испитот:",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(timeUntilExam(),
                    style: const TextStyle(fontSize: 18, color: Colors.red)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
