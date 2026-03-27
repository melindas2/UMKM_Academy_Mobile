import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/enrollment_view_model.dart';
import 'package:umkm_academy/views/list_material_screen.dart';
import 'package:umkm_academy/widgets/button.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  late EnrollmentViewModel _enrollmentVm;

  @override
  void initState() {
    super.initState();
    _enrollmentVm = EnrollmentViewModel();
    // Check enrollment status when screen loads
    _enrollmentVm.checkEnrollment(widget.courseId);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CourseViewModel>(
        context,
        listen: false,
      ).fetchCourseById(widget.courseId);
    });
  }

  void _handleMulaiBelajar(BuildContext context, String courseId) async {
    if (!_enrollmentVm.isEnrolled) {
      await _enrollmentVm.enroll(courseId);
      if (_enrollmentVm.error != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_enrollmentVm.error!)));
        return;
      }
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider.value(
          value: Provider.of<CourseViewModel>(context, listen: false),
          child: ListMaterialScreen(courseId: courseId),
        ),
      ),
    );
  }

  void _showUnenrollDialog(BuildContext context, String courseId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Keluar dari kursus?"),
        content: const Text(
          "Semua progres belajarmu akan dihapus dan kamu harus mulai dari awal jika mendaftar lagi.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _enrollmentVm.unenroll(context, courseId);
            },
            child: const Text("Keluar", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Pelajaran"),
        actions: [
          if (_enrollmentVm.isEnrolled)
            IconButton(
              icon: const Icon(Icons.exit_to_app),
              onPressed: () => _showUnenrollDialog(context, widget.courseId),
            ),
        ],
      ),
      body: Consumer<CourseViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.error != null) {
            return Center(child: Text("Error: ${vm.error}"));
          }

          if (vm.course == null) {
            return const Center(child: Text("Course not found"));
          }

          final course = vm.course!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Image.network(course.image ?? "", fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(height: 18.0),

                Text(
                  course.name,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),

                Text(
                  course.description,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),

                const SizedBox(height: 12),

                ListenableBuilder(
                  listenable: _enrollmentVm,
                  builder: (context, _) {
                    if (_enrollmentVm.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    // NEW: Check if the course is locked by prerequisites
                    final bool isLocked = course.prerequisiteMet == false;

                    return Column(
                      children: [
                        if (isLocked)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.lock,
                                  color: Colors.orange,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    "Selesaikan kelas prasyarat terlebih dahulu untuk membuka kelas ini.",
                                    style: TextStyle(
                                      color: Colors.orange[800],
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Button(
                          width: double.infinity,
                          // If locked, the button does nothing (disabled)
                          onTap: isLocked
                              ? null
                              : () => _handleMulaiBelajar(context, course.id),
                          buttonText: isLocked
                              ? "Kelas Terkunci"
                              : (_enrollmentVm.isEnrolled
                                    ? "Lanjutkan Belajar"
                                    : "Mulai Belajar"),
                          color: isLocked ? Colors.grey : Colors.blue,
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 20),

                Text(widget.courseId),
              ],
            ),
          );
        },
      ),
    );
  }
}
