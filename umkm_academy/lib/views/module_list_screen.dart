/* import 'package:flutter/material.dart';
import 'package:umkm_academy/widgets/course_list_card.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';

class ModuleListScreen extends StatefulWidget {
  final String courseId;
  const ModuleListScreen({super.key, required this.courseId});

  @override
  State<ModuleListScreen> createState() => _ModuleListState();
}

class _ModuleListState extends State<ModuleListScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      Provider.of<CourseViewModel>(
        context,
        listen: false,
      ).fetchModuleByCourseId(widget.courseId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar Modul")),
      body: Consumer<CourseViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (viewModel.error != null) {
            return Center(child: Text(viewModel.error!));
          }

          final modules = viewModel.modules;

          if (modules.isEmpty) {
            return const Center(child: Text("Belum ada modul"));
          }

          return ListView.builder(
            itemCount: modules.length,
            itemBuilder: (context, index) {
              final module = modules[index];
              return CourseListCard(
                imageUrl:
                    "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
                text1: module.name,
                text2: "Deskripsi singkat materi",
              );
            },
          );
        },
      ),
      /* Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView(
              children: [
                ListView.builder(
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  final course = courses[index];
                  return CourseListCard(
                    imageUrl: course["imageUrl"],
                    text1: course["text2"],
                    text2: "Deskripsi singkat materi",
                  );
                },
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
              ),
              ],
            ),
          ),
        ], 
      ), */
    );
  }
}
 */