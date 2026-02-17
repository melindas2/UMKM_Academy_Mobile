import 'package:flutter/material.dart';
import 'package:umkm_academy/widgets/back_top_bar.dart';
import 'package:umkm_academy/widgets/module_list_card.dart';

class ModuleListScreen extends StatefulWidget {
  const ModuleListScreen({super.key});

  @override
  State<ModuleListScreen> createState() => _ModuleListState();
}

class _ModuleListState extends State<ModuleListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BackTopBar(),
          Text("Selesai 1 daro 10 pelajaran"),
          ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              ListTile(
                title: Text("Pelajaran 1"),
                subtitle: Text("Deskripsi singkat pelajaran 1"),
              ),
              ListTile(
                title: Text("Pelajaran 2"),
                subtitle: Text("Deskripsi singkat pelajaran 2"),
              ),
              ListTile(
                title: Text("Pelajaran 3"),
                subtitle: Text("Deskripsi singkat pelajaran 3"),
              ),
            ],
          ),
          ListTile(
            title: Text("Pelajaran 1"),
            subtitle: Text("Deskripsi singkat pelajaran 1"),
          ),
          ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              ModuleListCard(
                imageUrl: "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
                text1: "hello",
                text2: "hello",
              ),
              ModuleListCard(
                imageUrl: "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
                text1: "hello",
                text2: "hello",
              ),
              ModuleListCard(
                imageUrl: "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
                text1: "hello",
                text2: "hello",
              ),
            ],
          ),
        ], 
      ),
    );
  }
}