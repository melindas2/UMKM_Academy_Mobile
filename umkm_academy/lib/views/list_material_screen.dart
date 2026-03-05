import 'package:flutter/material.dart';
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

class ListMaterialScreen extends StatefulWidget {
  final String courseId;

  const ListMaterialScreen({super.key, required this.courseId});

  @override
  State<ListMaterialScreen> createState() => _ListMaterialScreenState();
}

class _ListMaterialScreenState extends State<ListMaterialScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Materi"),
        shape: const Border(
          bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /* ClipRRect(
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
            const SizedBox(height: 18.0), */

            const Text(
              "Cara memasarkan produk",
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
              itemCount: materials.length,
              itemBuilder: (context, index) {
                final material = materials[index];
                return AccordionWidget(
                  title: material["name"],
                  children: (material["list_of_material"] as List)
                      .map<AccordionItem>((child) {
                        return AccordionItem(
                          title: child["name"],
                          leading: child["type"] == "video"
                              ? Icon(Icons.play_circle_outline)
                              : Icon(Icons.picture_as_pdf),

                          trailing: child["isCompleted"] == true
                              ? Icon(Icons.check_circle, color: Colors.green)
                              : Icon(Icons.circle_outlined, color: Colors.grey),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MaterialDetailScreen(
                                  materialId: child["id"].toString(),
                                ),
                              ),
                            );
                          }
                        );
                      })
                      .toList(),
                );
              },
            ),
            Text(widget.courseId),
          ],
        ),
      ),
    );
  }
}
