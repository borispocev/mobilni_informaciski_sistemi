import 'package:flutter/material.dart';
import 'exam.dart';
import 'exam_detail_screen.dart';
import 'package:intl/intl.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    bool isPast = exam.dateTime.isBefore(DateTime.now());
    String formattedDate = DateFormat('dd.MM.yyyy').format(exam.dateTime);
    String formattedTime = DateFormat('HH:mm').format(exam.dateTime);

    return Card(
      color: isPast ? Colors.grey[300] : Colors.lightBlue[50],
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      elevation: 6,
      child: ListTile(
        trailing: Icon(
          Icons.access_alarms_outlined,
          color: isPast ? Colors.green : Colors.red,
          size: 32,
        ),
        title: Padding(
          padding: EdgeInsetsGeometry.all(4),
          child: Text(
            exam.subjectName,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            textAlign: TextAlign.start,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.calendar_month, size: 16),
                const SizedBox(width: 4),
                Text(formattedDate),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.timelapse_outlined, size: 16),
                const SizedBox(width: 4),
                Text(formattedTime),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16),
                const SizedBox(width: 4),
                Text(exam.rooms.join(", ")),
              ],
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
          );
        },
      ),
    );
  }
}
