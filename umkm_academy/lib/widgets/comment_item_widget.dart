import 'package:flutter/material.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/format_time.dart';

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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.secondary,
                backgroundImage: comment.commenterPhoto != null
                    ? NetworkImage(comment.commenterPhoto!)
                    : null,
                child: comment.commenterPhoto == null
                    ? const Icon(Icons.person, color: AppColors.buttonColor,)
                    : null,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comment.commenterName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    Text(comment.comment),

                    const SizedBox(height: 5),

                    Text(
                      TimeUtils.formatTime(comment.timestamp),
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {
                          onReplyTap(comment.id);
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 10),
                        ),
                        child: const Text(
                          "Balas",
                          style: TextStyle(fontSize: 11, color: AppColors.buttonColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // 2. THE NESTED REPLIES
        if (comment.replies.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 58.0, bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Show all current replies in the list
                ...comment.replies.map(
                  (reply) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: AppColors.secondary,
                          backgroundImage: reply.commenterPhoto != null
                              ? NetworkImage(reply.commenterPhoto!)
                              : null,
                          child: reply.commenterPhoto == null
                              ? const Icon(Icons.person, size: 12)
                              : null,
                        ),
                        const SizedBox(width: 8),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                reply.commenterName,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                reply.comment,
                                style: const TextStyle(fontSize: 13),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                TimeUtils.formatTime(reply.timestamp),
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),

                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton(
                                  onPressed: () {
                                    //IMPORTANT: still use parent comment id
                                    onReplyTap(comment.id);
                                  },
                                  style: TextButton.styleFrom(
                                    
                                    padding: EdgeInsets.zero,
                                    minimumSize: const Size(0, 10),
                                  ),
                                  child: const Text(
                                    "Balas",
                                    style: TextStyle(fontSize: 11, color: AppColors.buttonColor),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 3. THE PAGINATION BUTTON
                // Temporary debug — add above the pagination button
                //Text("replies: ${comment.replies.length}, replyCount: ${comment.replyCount}"),
                if (comment.replyCount > comment.replies.length)
                  TextButton(
                    onPressed: () => onLoadMoreReplies(comment.id),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 30),
                    ),
                    child: Text(
                      "Lihat balasan lainnya...",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textMain,
                        fontWeight: FontWeight.bold,
                      ),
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
