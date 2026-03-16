import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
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
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
    final viewModel = Provider.of<CourseViewModel>(context, listen: false);

    viewModel.fetchCourseById(widget.courseId);
    viewModel.fetchModuleByCourseId(widget.courseId);
  });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
                  viewModel.course?.name??"",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
            
                Text(
                  "Deskripsi singkat materi",
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
            
                const SizedBox(height: 12),
            
                Row(
                  children: [
                    Button(onTap: () {}, buttonText: "Sertifikat kelulusan"),
                  ],
                ),
            
                /// List Material
                const SizedBox(height: 20),
            
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: modules.length,
                  itemBuilder: (context, index) {
                    final module = modules[index];
                    return AccordionWidget(
                      title: module.name,
                      children: module.materials.map((material) {
                        return AccordionItem(
                          title: material.name,
            
                          leading: material.type == "video"
                              ? Icon(Icons.play_circle_outline)
                              : Icon(Icons.picture_as_pdf),
            
                          trailing: Icon(Icons.circle_outlined),
            
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MaterialDetailScreen(
                                      material: material,
                                      courseId: widget.courseId,
                                      moduleId: module.id,
                                    ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    );
                  },
                ),
                Text(widget.courseId),
              ],
            ),
          );
        },
      ),
    );
  }
}
