import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/seminar_view_model.dart';
import 'package:umkm_academy/views/course_detail.dart';
import 'package:umkm_academy/views/seminar_detail.dart';
import 'package:umkm_academy/widgets/course_history_card.dart';

class CourseHistoryScreen extends StatefulWidget {
  const CourseHistoryScreen({super.key});

  @override
  State<CourseHistoryScreen> createState() => _CourseHistoryScreenState();
}

class _CourseHistoryScreenState extends State<CourseHistoryScreen> {
  List<bool> _selectedStatus = [true, false]; // ← declare this

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: const Text("Riwayat Kursus"),
    ),
    body: Consumer<CourseViewModel>(
      builder: (context, vm, child) {
        // ... your loading and error logic ...

        final bool showFinished = _selectedStatus[1];

        // Filter logic remains the same
        final filteredCourses = vm.courses.where((course) {
          if (showFinished) {
            return course.isPass == true;
          } else {
            return course.isPass == null || course.isPass == false;
          }
        }).toList();

        return Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              ToggleButtons(
                isSelected: _selectedStatus,
                onPressed: (index) {
                  setState(() {
                    for (int i = 0; i < _selectedStatus.length; i++) {
                      _selectedStatus[i] = i == index;
                    }
                  });
                },
                children: const [
                  Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("Sedang Berlangsung")),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("Selesai")),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: filteredCourses.isEmpty
                    ? const Center(child: Text("Tidak ada riwayat kursus"))
                    : ListView.separated(
                        itemCount: filteredCourses.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final course = filteredCourses[index];
                          return CourseHistoryCard(
                            imageUrl: course.image,
                            text1: course.name,
                            text2: "Level: ${course.level}",
                            text3: (course.isPass ?? false) ? "Selesai" : "Berlangsung",
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    ),
  );
  }

  
}
