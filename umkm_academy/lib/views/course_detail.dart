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
        builder: (_) => ChangeNotifierProvider(
          create: (_) => CourseViewModel()..fetchModuleByCourseId(courseId),
          child: ListMaterialScreen(courseId: courseId),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Pelajaran"),
        shape: const Border(
          bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
        ),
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
                    child: Image.network(
                      "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
                      fit: BoxFit.cover,
                    ),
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
                    return Button(
                      width: double.infinity,
                      onTap: () => _handleMulaiBelajar(context, course.id),
                      // Button text changes based on enrollment status
                      buttonText: _enrollmentVm.isEnrolled
                          ? "Lanjutkan Belajar"
                          : "Mulai Belajar",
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
