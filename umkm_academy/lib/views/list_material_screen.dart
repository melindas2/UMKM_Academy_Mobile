import 'package:flutter/material.dart';
import 'package:umkm_academy/views/material_detail_screen.dart';
import 'package:umkm_academy/widgets/button.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

final List<Map<String, dynamic>> materials = [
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
  {
    "id": 3,
    "isCompleted": false,
    "type": "pdf",
    "name": "Cara memasarkan produk 2",
    "order": 3,
  },
  {
    "id": 4,
    "isCompleted": false,
    "type": "pdf",
    "name": "Cara memasarkan produk 2",
    "order": 3,
  },
  {
    "id": 5,
    "isCompleted": false,
    "type": "pdf",
    "name": "Cara memasarkan produk 2",
    "order": 3,
  },
  {
    "id": 6,
    "isCompleted": false,
    "type": "pdf",
    "name": "Cara memasarkan produk 2",
    "order": 3,
  },
  {
    "id": 7,
    "isCompleted": false,
    "type": "pdf",
    "name": "Cara memasarkan produk 2",
    "order": 3,
  },
];

class ListMaterialScreen extends StatefulWidget {
  final String moduleId;

  const ListMaterialScreen({super.key, required this.moduleId});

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
                Button(
                  width: 180,
                  onTap: () {},
                  buttonText: "Sertifikat kehadiran",
                ),
                const SizedBox(width: 12),
                Button(onTap: () {}, buttonText: "Sertifikat kelulusan"),
              ],
            ),

            const SizedBox(height: 22.0),

            /// 🔥 Replace ListView with Column
            Column(
              children: List.generate(materials.length, (index) {
                final material = materials[index];

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  shape: const Border(
                    bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
                  ),
                  leading: Icon(
                    material["type"] == "video"
                        ? Icons.play_circle_outline
                        : Icons.picture_as_pdf,
                  ),
                  title: Text(material["name"]),
                  subtitle: Text("Order ${material["order"]}"),
                  trailing: Icon(
                    material["isCompleted"] == true
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MaterialDetailScreen(
                          materialId: material["id"].toString(),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),

            const SizedBox(height: 20),

            Text(widget.moduleId),
          ],
        ),
      ),
    );
  }
}
