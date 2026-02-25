// models/video_progress.dart
class VideoProgress {
  final String userId;
  final String videoId;
  final Duration watchDuration;     // Total time watched
  final Duration lastPosition;      // Where they left off
  final double completionPercentage; // 0.0 to 1.0
  final DateTime lastWatched;
  final List<WatchSession> sessions; // Detailed tracking
  
  VideoProgress({
    required this.userId,
    required this.videoId,
    required this.watchDuration,
    required this.lastPosition,
    required this.completionPercentage,
    required this.lastWatched,
    required this.sessions,
  });
  
  // Check if video is considered "completed" (e.g., watched 90%+)
  bool get isCompleted => completionPercentage >= 0.9;
  
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'videoId': videoId,
      'watchDurationMs': watchDuration.inMilliseconds,
      'lastPositionMs': lastPosition.inMilliseconds,
      'completionPercentage': completionPercentage,
      //'lastWatched': Timestamp.fromDate(lastWatched),
      'sessions': sessions.map((s) => s.toFirestore()).toList(),
    };
  }
}

class WatchSession {
  final DateTime startTime;
  final DateTime endTime;
  final Duration duration;
  
  WatchSession({
    required this.startTime,
    required this.endTime,
  }) : duration = endTime.difference(startTime);
  
  Map<String, dynamic> toFirestore() {
    return {
      //'startTime': Timestamp.fromDate(startTime),
      //'endTime': Timestamp.fromDate(endTime),
      'durationMs': duration.inMilliseconds,
    };
  }
}