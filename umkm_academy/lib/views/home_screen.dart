import 'package:flutter/material.dart';
import 'package:umkm_academy/views/course_list_screen.dart';
import 'package:umkm_academy/views/list_material_screen.dart';
import 'package:umkm_academy/views/module_list_screen.dart';
import 'package:umkm_academy/widgets/homepage_card.dart';

final List<Map<String, dynamic>> courses = [
  {
    "id": "1",
    "imageUrl":
        "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
    "text2": "Pengelolaan Keuangan",
  },
  {
    "id": "2",
    "imageUrl":
        "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
    "text2": "Cara memasarkan produk",
  },
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12.0), // Padding from screen edges
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Level 1",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "Lulus 2 dari 5 pelajaran",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    // Progress Bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(),
                            offset: const Offset(0, 4),
                            blurRadius: 10.0,
                          ),
                        ],
                      ),
                      child: LinearProgressIndicator(
                        value: 0.5,
                        minHeight: 17.0,
                        backgroundColor: Colors.grey[300],
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      "Level 1",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Semua pelajaran",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // Handle "Lihat semua" tap
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CourseListScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Lihat semua",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 15.0, // Add spacing between cards
                        children: courses.map((course) {
                          return HomePageCard(
                            imageUrl: course["imageUrl"],
                            text1: "Mata Pelajaran",
                            text2: course["text2"],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ListMaterialScreen(
                                    courseId: course["id"],
                                  ),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Untuk level mu",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // Handle "Lihat semua" tap
                            /* Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ModuleListScreen(courseId: "1",),
                              ),
                            ); */
                          },
                          child: Text(
                            "Lihat semua",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 15.0, // Add spacing between cards
                        children: courses.map((course) {
                          return HomePageCard(
                            imageUrl: course["imageUrl"],
                            text1: "Mata Pelajaran",
                            text2: course["text2"],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ListMaterialScreen(
                                    courseId: course["id"],
                                  ),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 20.0),
                    // riwayat belajar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Riwayat belajar",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Lihat semua",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    // riwayat belajar list
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 15.0, // Add spacing between cards
                        children: courses.map((course) {
                          return HomePageCard(
                            imageUrl: course["imageUrl"],
                            text1: "Mata Pelajaran",
                            text2: course["text2"],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ListMaterialScreen(
                                    courseId: course["id"],
                                  ),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
