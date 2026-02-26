import 'package:flutter/material.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

final List<Map<String, dynamic>> materialDetail = [
  {
    "id": 2, 
    "title": "Cara memasarkan produk",
    "description": "Deskripsi materi 1",
    "type": "pdf",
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
  final _commentController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    _commentController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Widget _buildContent(Map<String, dynamic> material) {
    final type = material["type"];

    if (type == "video") {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Icon(
            Icons.play_circle_outline,
            color: Colors.white,
            size: 64,
          ),
        ),
      );
    } else if (type == "pdf") {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.red),
        ),
        child: const Center(
          child: Icon(
            Icons.picture_as_pdf,
            color: Colors.red,
            size: 64,
          ),
        ),
      );
    }

    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Materi"),
        shape: const Border(bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1)),
      ),
      body: 
      Padding(
        padding: const EdgeInsets.all(16.0), 
        child: Column(
          children: [
            _buildContent(materialDetail[0]),
            const SizedBox(height: 18.0),
            /* Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(
                  color: Colors.black,
                  width: 2,
                ),
              ),
              child: Center(
                child: Icon(Icons.play_circle_outline, color: Colors.white, size: 64),
              ),
            ), */
            Expanded(child: ListView(
              padding: const EdgeInsets.only(top: 18.0),
              children: [
                Text(
                  materialDetail[0]["title"] as String,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8.0),
                Text(
                  materialDetail[0]["description"] as String,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 22.0),
                Text(
                  "Komentar",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8.0),
                Text(
                  "Punya pertanyaan? Silahkan bertanya disini",
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8.0),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFD9D9D9)),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          //height: 150,
                          child: TextField(
                            controller: _commentController,
                            textAlignVertical: TextAlignVertical.top,
                            maxLines: 5,
                            onChanged: (_) => setState(() {}),
                              decoration: InputDecoration(
                                hintText: "Apa yang ingin kamu tanyakan?",
                                alignLabelWithHint: true,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide: BorderSide(
                                    color: const Color(0xFFD0D0D0), 
                                    width: 1.0,
                                  ),
                                ),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 8.0 )
                              ),
                            ),
                        ),
                        const SizedBox(height: 10.0),
                        SubmitButton(onTap: () {
                          // Handle comment submission
                        }, 
                          buttonText: "Kirim komentar", 
                          color: _commentController.text.isEmpty ? Colors.grey : Colors.black,
                        ),
                        const SizedBox(height: 10.0),
                        Divider(color: const Color(0xFFD0D0D0), thickness: 2,),
                        const SizedBox(height: 10.0),
                        Container(
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFD9D9D9)),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          padding: const EdgeInsets.all(12.0),
                          child: ListView(
                            shrinkWrap: true,
                            //crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text("John Doe", style: TextStyle(fontWeight: FontWeight.bold),),
                              SizedBox(height: 4.0),
                              Text("Komentar pertama"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            )),
          ],
        ),
      )
    );
  }
}