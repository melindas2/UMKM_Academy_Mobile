import 'package:flutter/material.dart';

class RaporNilaiCard extends StatelessWidget {
  final String courseName;
  final String score;
  final bool isPassed;

  const RaporNilaiCard({
    super.key,
    required this.courseName,
    required this.score,
    required this.isPassed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        // Subtle border color based on status
        color: isPassed ? Colors.green.shade200 : Colors.red.shade200, 
        width: 1,
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(courseName, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              isPassed ? "Status: Lulus" : "Status: Tidak Lulus",
              style: TextStyle(color: isPassed ? Colors.green : Colors.red, fontSize: 12),
            ),
          ],
        ),
        CircleAvatar(
          backgroundColor: isPassed ? Colors.green : Colors.red,
          child: Text("$score", style: const TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
  }
}