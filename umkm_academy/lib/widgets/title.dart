import 'package:flutter/material.dart';

class Title extends StatelessWidget {
  final String text;
  final String? description;

  const Title({
    super.key,
    required this.text,
    this.description
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600
          ),
        ),
      ],
    );
  }
}