class CommentModel {
  final String id;
  final String commenterName;
  final String? commenterPhoto;
  final String comment;
  final DateTime timestamp;
  final int replyCount;
  final List<ReplyModel> replies;
  final bool hasReplies; 

  CommentModel({
    required this.id,
    required this.commenterName,
    this.commenterPhoto,
    required this.comment,
    required this.timestamp,
    this.replyCount = 0,
    this.replies = const [],
    this.hasReplies = false,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      commenterName: json['commenter_name'] ?? 'Anonim',
      commenterPhoto: json['commenter_photo'],
      comment: json['comment'] ?? '',
      replyCount: json['total'] ?? json['replyCount'] ?? 0,
      timestamp: json['timestamp'] != null 
        ? DateTime.parse(json['timestamp']) 
        : DateTime.now(),
      hasReplies: json['has_replies'] ?? false,
      replies: (json['replies'] as List?)
            ?.map((reply) => ReplyModel.fromJson(reply))
            .toList() ?? [],
    );
  }
}

class ReplyModel {
  final String id;
  final String commenterName;
  final String? commenterPhoto;
  final String comment;
  final DateTime timestamp;

  ReplyModel({
    required this.id,
    required this.commenterName,
    this.commenterPhoto,
    required this.comment,
    required this.timestamp,
  });

  factory ReplyModel.fromJson(Map<String, dynamic> json) {
    return ReplyModel(
      id: json['id'],
      commenterName: json['commenter_name'] ?? 'Anonim',
      commenterPhoto: json['commenter_photo'],
      comment: json['comment'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}