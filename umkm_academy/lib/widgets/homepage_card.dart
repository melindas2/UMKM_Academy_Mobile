/* import 'dart:math';
import 'package:flutter/material.dart';

class HomePageCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String? imageUrl;
  final String? text1;
  final String? text2;
  final Color? color;

  const HomePageCard({
    super.key, 
    this.onTap,
    this.imageUrl,  
    this.text1, 
    this.text2, 
    this.color = Colors.blueAccent,
  });
  
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;

    // Maximum card width for tablets/landscape
    final maxCardWidth = 300.0; 

    // Take the smaller of screen width or maxCardWidth
    final imageWidth = min(screenWidth * 0.8, maxCardWidth);
    final imageHeight = imageWidth * 0.64; // Keep 16:10 aspect ratio

    return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: imageWidth,
            height: imageHeight,
            child: Image.network(
              imageUrl ?? "",
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(text1 ?? "",),
        Text(text2 ?? "", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
      ],
    ),
  );
  }
}
 */