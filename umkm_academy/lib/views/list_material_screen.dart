import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/progress_view_model.dart';
import 'package:umkm_academy/views/assessment_test_screen.dart';
import 'package:umkm_academy/views/material_detail_screen.dart';
import 'package:umkm_academy/widgets/accordion.dart';
import 'package:umkm_academy/widgets/button.dart';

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
    debugPrint("calling fetchCompletedMaterials for: ${widget.courseId}");
    _progressVm.fetchCompletedMaterials(widget.courseId);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<CourseViewModel>(context, listen: false);

      viewModel.fetchCourseById(widget.courseId);
      viewModel.fetchModuleByCourseId(widget.courseId);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
    final viewModel = Provider.of<CourseViewModel>(context, listen: false);

    debugPrint("=== START LOADING courseId: ${widget.courseId} ===");

    try {
      await viewModel.fetchCourseById(widget.courseId);
      debugPrint("=== fetchCourseById done, course: ${viewModel.course?.name} ===");
    } catch (e) {
      debugPrint("=== fetchCourseById ERROR: $e ===");
    }

    try {
      await viewModel.fetchModuleByCourseId(widget.courseId);
      debugPrint("=== fetchModuleByCourseId done, modules count: ${viewModel.modules.length} ===");
    } catch (e) {
      debugPrint("=== fetchModuleByCourseId ERROR: $e ===");
    }

    debugPrint("=== DONE LOADING ===");
  });
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text("Daftar Materi"),
        shape: const Border(
          bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
        ),
      ),
      body: Consumer<CourseViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final modules = viewModel.modules;

          return SingleChildScrollView(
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

                const SizedBox(height: 12),

                Row(
                  children: [
                    Button(
                      color: AppColors.buttonColor,
                      onTap: () {},
                      buttonText: "Sertifikat kelulusan",
                    ),
                  ],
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
                        debugPrint("material.id: ${material.id}");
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
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AssessmentTestScreen(courseId: widget.courseId),
                        ),
                      );
                    },
                    child: Container(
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
                              color: Colors.white.withOpacity(0.15),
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
          );
        },
      ),
    );
  }
}
