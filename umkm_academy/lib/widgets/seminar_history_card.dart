import 'package:flutter/material.dart';

class SeminarHistoryCard extends StatelessWidget {
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final String? imageUrl;
  final String? text1;
  final String? text2;
  final String? text3;
  final bool showDelete;

  const SeminarHistoryCard({
    super.key,
    this.onTap,
    this.onDelete,
    this.imageUrl,
    this.text1,
    this.text2,
    this.text3,
    this.showDelete = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // Keeps items at the top
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: hasImage
                ? Image.network(
                    imageUrl!,
                    width: 120,
                    height: 90,
                    fit: BoxFit.cover,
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
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 7),
                Text(text2!, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 7),
                Text(text3 ?? "", maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),

          // Dot menu to delete course history
          if (showDelete)
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, size: 20, color: Colors.grey),
              padding: EdgeInsets.zero,
              onSelected: (value) {
                if (value == 'delete' && onDelete != null) onDelete!();
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline, size: 20, color: Colors.red),
                      SizedBox(width: 8),
                      Text(
                        'Hapus Riwayat',
                        style: TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _placeholder() {
    return Image.asset(
      'assets/default_seminar_picture.jpg',
      width: 120,
      height: 90,
      fit: BoxFit.cover,
    );
  }
}
