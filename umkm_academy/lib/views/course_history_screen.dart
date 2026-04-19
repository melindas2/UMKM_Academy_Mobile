import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/seminar_view_model.dart';
import 'package:umkm_academy/views/course_detail.dart';
import 'package:umkm_academy/views/seminar_detail.dart';
import 'package:umkm_academy/widgets/course_history_card.dart';
import 'package:umkm_academy/widgets/filter_tab.dart';

class CourseHistoryScreen extends StatefulWidget {
  const CourseHistoryScreen({super.key});

  @override
  State<CourseHistoryScreen> createState() => _CourseHistoryScreenState();
}

class _CourseHistoryScreenState extends State<CourseHistoryScreen> {
  List<bool> _selectedStatus = [true, false];

  void _handleTabChange(int index) {
    setState(() {
      for (int i = 0; i < _selectedStatus.length; i++) {
        _selectedStatus[i] = i == index;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<CourseViewModel>(
        context,
        listen: false,
      ).fetchCoursesHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text("Riwayat Kursus"),
        backgroundColor: AppColors.primary,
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      FilterTabItem(
                        label: 'Sedang Berlangsung',
                        isActive: _selectedStatus[0],
                        onTap: () => _handleTabChange(0),
                      ),
                      FilterTabItem(
                        label: 'Lulus',
                        isActive: _selectedStatus[1],
                        onTap: () => _handleTabChange(1),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: filteredCourses.isEmpty
                      ? const Center(child: Text("Tidak ada riwayat kursus"))
                      : ListView.separated(
                          itemCount: filteredCourses.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final course = filteredCourses[index];
                            return CourseHistoryCard(
                              imageUrl: course.image,
                              text1: course.name,
                              text2: "Level: ${course.level}",
                              text3: (course.isPass ?? false)
                                  ? "Selesai"
                                  : "Berlangsung",
                              showDelete: !(course.isPass ?? false),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ChangeNotifierProvider(
                                      create: (_) =>
                                          CourseViewModel()
                                            ..fetchCourseById(course.id),
                                      child: CourseDetailScreen(
                                        courseId: course.id,
                                      ),
                                    ),
                                  ),
                                );
                              },
                              onDelete: () async {
                                final confirm = await showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: const Text("Hapus Riwayat"),
                                    content: const Text(
                                      "Yakin ingin menghapus kursus ini? Semua progress mu akan terhapus",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, false),
                                        child: const Text("Batal"),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: const Text(
                                          "Hapus",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  ),
                                );

                                if (confirm == true) {
                                  final success =
                                      await Provider.of<CourseViewModel>(
                                        context,
                                        listen: false,
                                      ).unenrollCourse(course.id);

                                  if (success) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Riwayat kursus dihapus"),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Gagal menghapus"),
                                      ),
                                    );
                                  }
                                }
                              },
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
