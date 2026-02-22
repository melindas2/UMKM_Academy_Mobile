import 'package:flutter/material.dart';

final List<Map<String, dynamic>> materialDetail = [
  {
    "id": 2, 
    "title": "Cara memasarkan produk",
    "description": "Deskripsi materi 1",
    "type": "video",
    "contentUrl": "https://www.youtube.com/watch?v=dQw4w9WgXcQ",
  },
];

class MaterialDetailScreen extends StatefulWidget {
  final String materialId;
  const MaterialDetailScreen({super.key, required this.materialId});

  @override
  State<MaterialDetailScreen> createState() => _MaterialDetailScreenState();
}

class _MaterialDetailScreenState extends State<MaterialDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Materi"),
        shape: const Border(bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // video container
          Container(
            height: 200,
            color: Colors.black,
            child: Center(
              child: Icon(Icons.play_circle_outline, color: Colors.white, size: 64),
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            materialDetail[0]["title"] as String,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(
            materialDetail[0]["description"] as String,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 8.0),
          Text(
            "Komentar",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(
            "Punya pertanyaan? Silahkan bertanya disini",
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 8.0),
          TextField(
            decoration: InputDecoration(
              hintText: "Tulis komentar Anda",
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}