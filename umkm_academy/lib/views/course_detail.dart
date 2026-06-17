import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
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
    /* WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CourseViewModel>(
        context,
        listen: false,
      ).fetchCourseById(widget.courseId);
    }); */
  }

  void _handleMulaiBelajar(/* BuildContext context, */ String courseId) async {
    if (!_enrollmentVm.isEnrolled) {
      await _enrollmentVm.enroll(courseId);
      if (!mounted) return;
      /* debugPrint(
        "=== after enroll: isEnrolled=${_enrollmentVm.isEnrolled}, error=${_enrollmentVm.error} ===",
      ); */

      if (_enrollmentVm.error != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_enrollmentVm.error!)));
        return;
      }
    }

    if (!mounted) return;

    /* debugPrint("=== navigating with courseId: $courseId ===");
    */
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MultiProvider(
          providers: [
            ChangeNotifierProvider.value(
              value: Provider.of<CourseViewModel>(context, listen: false),
            ),
            ChangeNotifierProvider.value(
              value: _enrollmentVm, // pass the local instance directly
            ),
          ],
          child: ListMaterialScreen(courseId: courseId),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        /* shape: const Border(
          bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
        ), */
        title: const Text(
          "Detail Pelajaran",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      body: Consumer<CourseViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator(
              color: AppColors.buttonColor,
              backgroundColor: AppColors.primary,
            ));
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
                    child: course.image != null && course.image!.isNotEmpty
                        ? Image.network(
                            course.image!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.asset(
                                  "assets/default_course.jpg",
                                  fit: BoxFit.cover,
                                ),
                          )
                        : Image.asset(
                            "assets/default_course.jpg",
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                const SizedBox(height: 18.0),

                Text(
                  course.name,
                  style: TextStyle(
                    color: AppColors.textMain,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  course.description,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFFD0D0D0)),
                  ),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Lembaga",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        spacing: 7,
                        children: [
                          CircleAvatar(
                            backgroundImage:
                                (course.institutionLogo != null &&
                                    course.institutionLogo!.isNotEmpty)
                                ? NetworkImage(course.institutionLogo!)
                                : const AssetImage(
                                        "assets/institution_default.jpg",
                                      )
                                      as ImageProvider,
                          ),
                          Text(
                            course.institutionName ??
                                "Nama Lembaga Tidak Tersedia",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "Guru",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        spacing: 7,
                        children: [
                          CircleAvatar(
                            backgroundImage:
                                (course.teacherProfilePicture != null &&
                                    course.teacherProfilePicture!.isNotEmpty)
                                ? NetworkImage(course.teacherProfilePicture!)
                                : const AssetImage(
                                        "assets/institution_default.jpg",
                                      )
                                      as ImageProvider,
                          ),
                          Text(
                            course.teacherName ?? "Nama Guru Tidak Tersedia",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                //Text(widget.courseId),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Consumer<CourseViewModel>(
        // Use Consumer here
        builder: (context, courseVm, child) {
          // Also listen to enrollment status changes
          return ListenableBuilder(
            listenable: _enrollmentVm,
            builder: (context, _) {
              final course = courseVm.course;

              // While loading or if course is null, show a placeholder or nothing
              if (courseVm.isLoading || course == null) {
                return const SizedBox.shrink();
              }

              final bool isLocked = course.prerequisiteMet == false;

              return Container(
                decoration: BoxDecoration(
                  //color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Button(
                      color: AppColors.buttonColor,
                      width: double.infinity,
                      onTap: () {
                        if (isLocked) {
                          _showPrerequisiteSheet(context, course);
                        } else {
                          _handleMulaiBelajar(/* context, */ course.id);
                        }
                      },
                      buttonText: isLocked
                          ? "Kelas Terkunci"
                          : (_enrollmentVm.isEnrolled
                                ? "Lanjutkan Belajar"
                                : "Mulai Belajar"),
                      // Assuming your custom Button widget handles 'color'
                      // color: isLocked ? Colors.grey : Colors.blue,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showPrerequisiteSheet(BuildContext context, dynamic course) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top indicator
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 24),

              // Icon container
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  size: 42,
                  color: Colors.orange,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Kelas Belum Terbuka",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text(
                "Kamu harus menyelesaikan kelas ${course.prerequisiteName ?? 'prasyarat'} sebelum bisa mengambil kelas ini.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.grey[700],
                ),
              ),

              const SizedBox(height: 28),

              // Primary button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.pop(context);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChangeNotifierProvider<CourseViewModel>(
                          create: (_) =>
                              CourseViewModel()
                                ..fetchCourseById(course.prerequisiteCourseId),
                          child: CourseDetailScreen(
                            courseId: course.prerequisiteCourseId,
                          ),
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "Lihat Kelas Prasyarat",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Secondary button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Nanti Saja",
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
