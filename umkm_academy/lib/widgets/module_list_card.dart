import 'package:flutter/material.dart';

class ModuleListCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String? imageUrl;
  final String? text1;
  final String? text2;

  const ModuleListCard({
    super.key,
    this.onTap,
    this.imageUrl,
    this.text1, 
    this.text2,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.network(
            imageUrl ?? "",
            width: 150,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text1 ?? ""),
              Text(text2 ?? ""),
            ],
          ),
        )
      ],
    );
  }
}