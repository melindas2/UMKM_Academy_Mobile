import 'package:flutter/material.dart';

class Card extends StatelessWidget {
  final VoidCallback onTap;
  final String? imageUrl;
  final String? text1;
  final String? text2;
  final Color? color;

  const Card({
    super.key, 
    required this.onTap,
    this.imageUrl,  
    this.text1, 
    this.text2, 
    this.color = Colors.blueAccent,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}