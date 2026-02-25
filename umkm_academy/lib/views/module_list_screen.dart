import 'package:flutter/material.dart';
import 'package:umkm_academy/widgets/module_list_card.dart';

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

class ModuleListScreen extends StatefulWidget {
  const ModuleListScreen({super.key});

  @override
  State<ModuleListScreen> createState() => _ModuleListState();
}

class _ModuleListState extends State<ModuleListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Modul"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView(
              children: [
                ListView.builder(
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  final course = courses[index];
                  return ModuleListCard(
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
      ),
    );
  }
}