import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/enrollment_view_model.dart';
import 'package:umkm_academy/view_model/progress_view_model.dart';
import 'package:umkm_academy/views/assessment_test_screen.dart';
import 'package:umkm_academy/views/material_detail_screen.dart';
import 'package:umkm_academy/widgets/accordion.dart';
import 'package:umkm_academy/widgets/button.dart';
import 'package:url_launcher/url_launcher.dart';

class ListMaterialScreen extends StatefulWidget {
  final String courseId;

  const ListMaterialScreen({super.key, required this.courseId});

  @override
  State<ListMaterialScreen> createState() => _ListMaterialScreenState();
}

class _ListMaterialScreenState extends State<ListMaterialScreen> {
  late ProgressViewModel _progressVm;
  @override
  void initState() {
    super.initState();

    _progressVm = ProgressViewModel();
    //debugPrint("calling fetchCompletedMaterials for: ${widget.courseId}");
    _progressVm.fetchCompletedMaterials(widget.courseId);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final enrollVm = Provider.of<EnrollmentViewModel>(context, listen: false);
      final courseVm = Provider.of<CourseViewModel>(context, listen: false);

      // enrollment status + certificate status
      enrollVm.checkEnrollment(widget.courseId);
      enrollVm.fetchCourseStatus(widget.courseId);

      // course data
      await courseVm.fetchCourseById(widget.courseId);
      await courseVm.fetchModuleByCourseId(widget.courseId);
    });
  }

  void _openPdfUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal membuka link sertifikat")),
        );
      }
    }
    //debugPrint("Opening PDF: $url");
  }

  Future<void> _refreshData() async {
    final enrollVm = Provider.of<EnrollmentViewModel>(context, listen: false);
    final courseVm = Provider.of<CourseViewModel>(context, listen: false);

    await Future.wait([
      _progressVm.fetchCompletedMaterials(widget.courseId),
      enrollVm.checkEnrollment(widget.courseId),
      enrollVm.fetchCourseStatus(widget.courseId),
      courseVm.fetchCourseById(widget.courseId),
      courseVm.fetchModuleByCourseId(widget.courseId),
    ]);
  }

  Future<void> _generateNewCertificate() async {
    final enrollVm = Provider.of<EnrollmentViewModel>(context, listen: false);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final url = await enrollVm.generateCertificate(widget.courseId);

      if (!mounted) return;

      Navigator.pop(context); // close loading

      if (url != null && url.isNotEmpty) {
        _openPdfUrl(
          url,
        ); // allows user to open the newly certificate immediately
      } else {
        throw Exception("URL kosong");
      }
    } catch (e) {
      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal membuat sertifikat: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          "Daftar Materi",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      body: Consumer<CourseViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator(
              color: AppColors.buttonColor,
              backgroundColor: AppColors.primary,
            ));
          }

          final modules = viewModel.modules;

          return RefreshIndicator(
            onRefresh: _refreshData,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // course name
                  Text(
                    viewModel.course?.name ?? "",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  Text(
                    viewModel.course?.description ?? "",
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Minimum nilai lulus",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  Text(
                    (viewModel.course?.minimumPassingScore ?? "").toString(),
                    style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                  ),

                  const SizedBox(height: 12),

                  Consumer<EnrollmentViewModel>(
                    builder: (context, enrollVm, _) {
                      final bool isEnabled = enrollVm.isPassed;

                      return Row(
                        children: [
                          Button(
                            color: isEnabled
                                ? AppColors.buttonColor
                                : Colors.grey,
                            onTap: enrollVm.isGenerating
                                ? null
                                : () {
                                    if (enrollVm.isPassed) {
                                      _generateNewCertificate();
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Perlu lulus ujian kelulusan",
                                          ),
                                        ),
                                      );
                                    }
                                  },
                            buttonText: isEnabled
                                ? "Ambil Sertifikat"
                                : "Ambil sertifikat",
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  /// List Material
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: modules.length,
                    itemBuilder: (context, index) {
                      final module = modules[index];
                      return AccordionWidget(
                        title: module.name,
                        children: module.materials.map((material) {
                          //debugPrint("material.id: ${material.id}");
                          return AccordionItem(
                            title: material.name,

                            leading: material.type == "video"
                                ? Icon(Icons.play_circle_outline)
                                : Icon(Icons.picture_as_pdf),

                            trailing: ListenableBuilder(
                              listenable: _progressVm,
                              builder: (context, _) {
                                final isDone = _progressVm.completedMaterialIds
                                    .contains(material.id);
                                return Icon(
                                  isDone
                                      ? Icons.check_circle
                                      : Icons.circle_outlined,
                                  color: isDone ? Colors.green : Colors.grey,
                                );
                              },
                            ),

                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MaterialDetailScreen(
                                    material: material,
                                    courseId: widget.courseId,
                                    moduleId: module.id,
                                  ),
                                ),
                              );
                              _progressVm.fetchCompletedMaterials(
                                widget.courseId,
                              );
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),

                  //const SizedBox(height: 20),

                  //const SizedBox(height: 16),
                  if (viewModel.course?.hasAssessment == true) ...[
                    //const SizedBox(height: 28),
                    GestureDetector(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AssessmentTestScreen(
                              courseId: widget.courseId,
                              courseName:
                                  viewModel.course?.name ?? "Unknown Course",
                            ),
                          ),
                        );

                        if (!mounted) return;

                        final enrollVm = Provider.of<EnrollmentViewModel>(
                          context,
                          listen: false,
                        );

                        await enrollVm.fetchCourseStatus(widget.courseId);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(top: 24),
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.buttonColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.assignment_outlined,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Ujian Kelulusan",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Uji pemahaman kamu di sini",
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white70,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                  const SizedBox(height: 20),
                  //Text(widget.courseId),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
