import 'package:flutter/material.dart';
import 'package:umkm_academy/views/list_material_screen.dart';
import 'package:umkm_academy/views/module_list_screen.dart';
import 'package:umkm_academy/widgets/homepage_card.dart';

final List<Map<String, dynamic>> courses = [
  {
    "id": "1",
    "imageUrl": "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
    "text2": "Pengelolaan Keuangan",
  },
  {
    "id": "2",
    "imageUrl": "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                    Text(
                      "Sedang berlangsung",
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
                          MaterialPageRoute(builder: (context) => ModuleListScreen()),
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
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ListMaterialScreen(moduleId: course["id"])),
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
                    Text(
                      "Lihat semua",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    )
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
                          onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ListMaterialScreen(moduleId: course["id"])),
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
                    )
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
                          onTap: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => ListMaterialScreen(moduleId: course["id"])),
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
