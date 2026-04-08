import 'package:flutter/material.dart';
import 'package:umkm_academy/utils/app_colors.dart';

import '../model/comment_model.dart';
class CommentItem extends StatelessWidget {
  final CommentModel comment;
  final Function(String commentId) onReplyTap;
  final Function(String commentId) onLoadMoreReplies;

  const CommentItem({
    super.key, 
    required this.comment, 
    required this.onReplyTap,
    required this.onLoadMoreReplies, 
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- 1. THE PARENT COMMENT ---
        ListTile(
          leading: CircleAvatar(
            backgroundImage: comment.commenterPhoto != null 
                ? NetworkImage(comment.commenterPhoto!) 
                : null,
            child: comment.commenterPhoto == null ? Icon(Icons.person) : null,
          ),
          title: Text(comment.commenterName, style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(comment.comment),
          trailing: TextButton(
            onPressed: () {
              onReplyTap(comment.id);
            },
            child: Text("Balas", style: TextStyle(fontSize: 12)),
          ),
        ),

        // --- 2. THE NESTED REPLIES ---
        if (comment.replies.isNotEmpty)
  Padding(
    padding: const EdgeInsets.only(left: 58.0, bottom: 10), 
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Show all current replies in the list
        ...comment.replies.take(2).map((reply) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 12,
                backgroundImage: reply.commenterPhoto != null 
                    ? NetworkImage(reply.commenterPhoto!) 
                    : null,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(reply.commenterName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    Text(reply.comment, style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        )),

        // 3. THE PAGINATION BUTTON
        // Only show if the backend total says there are more than what we have loaded
        if (comment.replyCount > comment.replies.length)
          TextButton(
            onPressed: () => onLoadMoreReplies(comment.id),
            style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 30)),
            child: Text(
              "Lihat balasan lainnya...", 
              style: TextStyle(fontSize: 12, color: AppColors.textMain, fontWeight: FontWeight.bold)
            ),
          ),
      ],
    ),
  ),
        Divider(height: 1),
      ],
    );
  }
}