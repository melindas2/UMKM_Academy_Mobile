import 'package:flutter/material.dart';

class CourseListCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String? imageUrl;
  final String? text1;
  final String? text2;

  const CourseListCard({
    super.key,
    this.onTap,
    this.imageUrl,
    this.text1,
    this.text2,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage = imageUrl != null && imageUrl!.isNotEmpty;
    return InkWell(
      onTap: onTap,
      child: 
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: hasImage
                  ? Image.network(
                      imageUrl!,
                      width: 120,
                      height: 90,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _placeholder();
                      },
                    )
                  : _placeholder(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text1!, 
                    maxLines: 1, 
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ), 
                  const SizedBox(height: 7),
                  Text(text2!, maxLines: 2, overflow: TextOverflow.ellipsis,)
                ],
              ),
            ),
          ],
        ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: 120,
      height: 90,
      color: Colors.grey.shade300,
      child: const Icon(Icons.image_not_supported, color: Colors.grey),
    );
  }
}
