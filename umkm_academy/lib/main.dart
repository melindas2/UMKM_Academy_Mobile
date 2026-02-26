import 'package:flutter/material.dart';
import 'package:umkm_academy/widgets/bottom_navbar.dart';

void main() {
  runApp(const UMKMAcademy());
}

class UMKMAcademy extends StatelessWidget {
  const UMKMAcademy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: BottomNavBar());
  }
}