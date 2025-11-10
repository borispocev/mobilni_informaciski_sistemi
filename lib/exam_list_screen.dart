import 'package:flutter/material.dart';
import 'exam.dart';
import 'exam_card.dart';

class ExamListScreen extends StatelessWidget {
  final String studentIndex = "221209";

  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(
      subjectName: "Напредно програмирање",
      dateTime: DateTime(2026, 1, 15, 10, 0),
      rooms: ["Lab 138"],
    ),
    Exam(
      subjectName: "Бази на податоци",
      dateTime: DateTime(2026, 1, 20, 9, 0),
      rooms: ["Lab 13"],
    ),
    Exam(
      subjectName: "Алгоритми и податочни структури",
      dateTime: DateTime(2025, 1, 25, 11, 0),
      rooms: ["Lab 12"],
    ),
    Exam(
      subjectName: "Оперативни системи",
      dateTime: DateTime(2024, 12, 28, 10, 0),
      rooms: ["TMF 315"],
    ),
    Exam(
      subjectName: "Компјутерски мрежи и безбедност",
      dateTime: DateTime(2025, 2, 1, 8, 0),
      rooms: ["MF AMF"],
    ),
    Exam(
      subjectName: "Мобилни апликации",
      dateTime: DateTime(2025, 2, 5, 9, 0),
      rooms: ["FINKI AMF"],
    ),
    Exam(
      subjectName: "Информациска безбедност",
      dateTime: DateTime(2025, 2, 10, 10, 30),
      rooms: ["Lab 2"],
    ),
    Exam(
      subjectName: "Вештачка интелигенција",
      dateTime: DateTime(2025, 2, 15, 9, 0),
      rooms: ["Lab 3"],
    ),
    Exam(
      subjectName: "Интегрирани системи",
      dateTime: DateTime(2025, 2, 20, 12, 0),
      rooms: ["Lab 215"],
    ),
    Exam(
      subjectName: "Машинско учење",
      dateTime: DateTime(2025, 2, 25, 10, 0),
      rooms: ["Lab 138"],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => b.dateTime.compareTo(a.dateTime));

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.person_outlined, size: 32),
        title: Text(
          "Распоред на испити - $studentIndex",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
        padding: EdgeInsets.all(6),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blueAccent,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Center(
            child: Chip(
              backgroundColor: Colors.white30,
              label: Text(
                "Вкупно испити: ${exams.length}",
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
