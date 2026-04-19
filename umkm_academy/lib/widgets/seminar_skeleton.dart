import 'package:flutter/material.dart';

class SeminarSkeleton extends StatelessWidget {
  const SeminarSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Container(
                width: 55,
                height: 55,
                color: Colors.grey[300],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 14, color: Colors.grey[300]),
                    const SizedBox(height: 6),
                    Container(height: 12, width: 120, color: Colors.grey[300]),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}