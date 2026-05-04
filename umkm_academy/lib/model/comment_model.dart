class CommentModel {
  final String id;
  final String commenterName;
  final String? commenterPhoto;
  final String comment;
  final DateTime timestamp;
  int replyCount;
  List<ReplyModel> replies;
  final bool hasReplies;

  CommentModel({
    required this.id,
    required this.commenterName,
    this.commenterPhoto,
    required this.comment,
    required this.timestamp,
    this.replyCount = 0,
    List<ReplyModel>? replies, 
    //this.replies = const [],
    this.hasReplies = false,
  }): replies = replies ?? [];

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      commenterName: json['commenter_name'] ?? 'Anonim',
      commenterPhoto: json['commenter_photo'],
      comment: json['comment'] ?? '',
      replyCount: json['total'] ?? json['replyCount'] ?? 0,
      timestamp: _parseTimestamp(json['timestamp']),
      hasReplies: json['has_replies'] ?? false,
      replies: (json['replies'] as List?)
              ?.map((reply) => ReplyModel.fromJson(reply))
              .toList() ??
          [],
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
      timestamp: _parseTimestamp(json['timestamp']),
    );
  }
}

DateTime _parseTimestamp(dynamic value) {
  try {
    // Case 1: already ISO string
    if (value is String) {
      return DateTime.parse(value);
    }

    // Case 2: Firestore Timestamp map
    if (value is Map && value.containsKey('_seconds')) {
      return DateTime.fromMillisecondsSinceEpoch(
        (value['_seconds'] as int) * 1000,
      );
    }

    // Case 3: null or unknown
    return DateTime.now();
  } catch (e) {
    return DateTime.now();
  }
}