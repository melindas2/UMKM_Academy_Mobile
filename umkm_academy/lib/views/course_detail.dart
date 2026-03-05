import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/views/list_material_screen.dart';
import 'package:umkm_academy/views/material_detail_screen.dart';
import 'package:umkm_academy/widgets/accordion.dart';
import 'package:umkm_academy/widgets/button.dart';

final List<Map<String, dynamic>> materials = [
  {
    "id": 1,
    "isCompleted": true,
    "name": "Pengelolaan Keuangan",
    "order": 1,
    "list_of_material": [
      {
        "id": 1,
        "isCompleted": true,
        "type": "video",
        "name": "Pengelolaan Keuangan",
        "order": 1,
      },
      {
        "id": 2,
        "isCompleted": false,
        "type": "pdf",
        "name": "Cara memasarkan produk",
        "order": 2,
      },
    ],
  },
  {
    "id": 2,
    "isCompleted": false,
    "name": "Cara memasarkan produk",
    "order": 2,
    "list_of_material": [
      {
        "id": 1,
        "isCompleted": true,
        "type": "video",
        "name": "Pengelolaan Keuangan",
        "order": 1,
      },
      {
        "id": 2,
        "isCompleted": false,
        "type": "pdf",
        "name": "Cara memasarkan produk",
        "order": 2,
      },
    ],
  },
  {
    "id": 3,
    "isCompleted": false,
    "name": "Cara memasarkan produk 2",
    "order": 3,
    "list_of_material": [
      {
        "id": 1,
        "isCompleted": true,
        "type": "video",
        "name": "Pengelolaan Keuangan",
        "order": 1,
      },
      {
        "id": 2,
        "isCompleted": false,
        "type": "pdf",
        "name": "Cara memasarkan produk",
        "order": 2,
      },
    ],
  },
];

class CourseDetailScreen extends StatefulWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CourseViewModel()..fetchCourseById(widget.courseId),
        ),
        /* ChangeNotifierProvider(
          create: (_) => ModuleViewModel()..fetchModules(widget.courseId),
        ), */
      ],
      child: Scaffold(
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
                    "Deskripsi singkat materi",
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),

                  const SizedBox(height: 12),

                  Button(
                    width: double.infinity,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ListMaterialScreen(courseId: widget.courseId),
                        ),
                      );
                    },
                    buttonText: "Mulai belajar",
                  ),

                  /// List Material
                  const SizedBox(height: 20),

                  const SizedBox(height: 20),

                  const Text(
                    "Modul yang akan dipelajari",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 17),

                  //Divider(color: const Color(0xFFD0D0D0), thickness: 2),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: materials.length,
                    itemBuilder: (context, index) {
                      final material = materials[index];
                      return AccordionWidget(
                        title: material["name"],
                        children: (material["list_of_material"] as List)
                            .map<AccordionItem>((child) {
                              return AccordionItem(
                                title: child["name"],
                                /* leading: child["type"] == "video"
                              ? Icon(Icons.play_circle_outline)
                              : Icon(Icons.picture_as_pdf),

                          trailing: child["isCompleted"] == true
                              ? Icon(Icons.check_circle, color: Colors.green)
                              : Icon(Icons.circle_outlined, color: Colors.grey), */
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          MaterialDetailScreen(
                                            materialId: child["id"].toString(),
                                          ),
                                    ),
                                  );
                                },
                              );
                            })
                            .toList(),
                      );
                    },
                  ),
                  Text(widget.courseId),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
