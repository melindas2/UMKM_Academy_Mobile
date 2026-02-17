import 'package:flutter/material.dart';
import 'package:umkm_academy/widgets/back_top_bar.dart';

class ModuleDetail extends StatefulWidget {
  const ModuleDetail({super.key});

  @override
  State<ModuleDetail> createState() => _ModuleDetailState();
}

class _ModuleDetailState extends State<ModuleDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BackTopBar(),
          Text("Module Detail Screen")
        ], 
      ),
    );
  }
}