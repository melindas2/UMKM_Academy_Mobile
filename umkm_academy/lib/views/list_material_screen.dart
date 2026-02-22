import 'package:flutter/material.dart';
import 'package:umkm_academy/views/material_detail_screen.dart';

final List<Map<String, dynamic>> materials = [
  {
    "id": 1,
    "isCompleted": true,
    "type": "video",
    "name": "Pengelolaan Keuangan",
    "order": 1,
    "access": true,
  },
  {
    "id": 2,
    "isCompleted": false,
    "type": "pdf",
    "name": "Cara memasarkan produk",
    "order": 2,
    "access": true,
  },
  {
    "id": 3,
    "isCompleted": false,
    "type": "pdf",
    "name": "Cara memasarkan produk 2",
    "order": 3,
    "access": false,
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
        shape: const Border(bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1)),
      ),
      body: Column(
        children: [
          Expanded(
             child: ListView.builder(
              itemCount: materials.length,
              itemBuilder: (context, index) {
                final material = materials[index];
                return ListTile(
                  shape: const Border(bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1)),
                  leading: Icon(material["type"] == "video" ? Icons.play_circle_outline : Icons.picture_as_pdf),
                  title: Text(material["name"]),
                  subtitle: Text("Order ${material["order"]}"),
                  //trailing: Icon(material["isCompleted"] as bool ? Icons.check_circle : Icons.circle_outlined),
                  trailing: Icon(
                    material["access"] == false 
                    ? Icons.lock
                    : material["isCompleted"] == true ? Icons.check_circle : Icons.circle_outlined
                    ,
                  ),
                  onTap: () {
                    // Handle tap on material
                    if (material["access"] == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MaterialDetailScreen(materialId: material["id"].toString())),
                      );
                    } else {
                      // Show access denied message
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Anda belum memiliki akses ke materi ini")),
                      );
                    }
                  },
                );
              },
            ),
          ),
          Text(widget.moduleId),
        ], 
      ),
    );
  }
}