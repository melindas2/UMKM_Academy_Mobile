/* import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../services/progress_service.dart';

class VideoPlayerViewModel extends ChangeNotifier {
  // Controllers
  late VideoPlayerController _videoController;
  final ProgressService _progressService;
  final String userId;
  final String moduleId;
  final String videoId;
  
  // Video state
  bool _isInitialized = false;
  bool _isPlaying = false;
  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;
  
  // 📊 TRACKING VARIABLES
  double _maxWatchPercentage = 0.0;      // Highest percentage reached
  bool _hasCompleted = false;             // Watched 90%+?
  bool _hasTriggeredCompletion = false;   // Prevent multiple updates
  List<double> _watchHistory = [];        // Optional: track segments
  
  // Constants
  static const double COMPLETION_THRESHOLD = 0.90; // 90% = complete
  static const Duration SAVE_INTERVAL = Duration(seconds: 10);
  static const Duration UPDATE_THRESHOLD = Duration(seconds: 2); // Min seek to count
  
  // Getters
  VideoPlayerController get videoController => _videoController;
  bool get isInitialized => _isInitialized;
  bool get isPlaying => _isPlaying;
  double get currentPercentage => _totalDuration.inMilliseconds > 0 
      ? _currentPosition.inMilliseconds / _totalDuration.inMilliseconds 
      : 0;
  double get maxWatchPercentage => _maxWatchPercentage;
  bool get hasCompleted => _hasCompleted;
  
  VideoPlayerViewModel({
    required ProgressService progressService,
    required this.userId,
    required this.moduleId,
    required this.videoId,
    required String videoUrl,
  }) : _progressService = progressService {
    _initializeVideo(videoUrl);
    _loadSavedProgress();
  }
  
  // Load previously saved progress
  Future<void> _loadSavedProgress() async {
    final progress = await _progressService.getVideoProgress(
      userId, moduleId, videoId
    );
    
    if (progress != null) {
      _maxWatchPercentage = progress['maxPercentage'] ?? 0.0;
      _hasCompleted = _maxWatchPercentage >= COMPLETION_THRESHOLD;
      
      // If they already completed, mark it
      if (_hasCompleted) {
        _hasTriggeredCompletion = true;
      }
      
      notifyListeners();
    }
  }
  
  void _initializeVideo(String url) {
    _videoController = VideoPlayerController.network(url)
      ..initialize().then((_) {
        _totalDuration = _videoController.value.duration;
        _isInitialized = true;
        
        // Start position tracking
        _videoController.addListener(_onVideoPositionChanged);
        
        notifyListeners();
      });
  }
  
  // 🎯 KEY METHOD: Track position changes
  void _onVideoPositionChanged() {
    if (!_videoController.value.isInitialized) return;
    
    final newPosition = _videoController.value.position;
    final oldPosition = _currentPosition;
    _currentPosition = newPosition;
    _isPlaying = _videoController.value.isPlaying;
    
    // Calculate current percentage
    final currentPercentage = this.currentPercentage;
    
    // 📈 Update max watch percentage if we've gone further
    if (currentPercentage > _maxWatchPercentage) {
      _maxWatchPercentage = currentPercentage;
      
      // 💾 Save progress (throttled)
      _saveProgress();
      
      // 🏆 Check for completion (90% watched)
      if (!_hasCompleted && currentPercentage >= COMPLETION_THRESHOLD) {
        _handleVideoCompletion();
      }
    }
    
    // Optional: Track seeking behavior (for analytics)
    final seekDistance = (newPosition - oldPosition).abs();
    if (seekDistance > UPDATE_THRESHOLD) {
      _trackSeek(oldPosition, newPosition);
    }
    
    notifyListeners();
  }
  
  // 🏆 Handle video completion
  Future<void> _handleVideoCompletion() async {
    if (_hasTriggeredCompletion) return;
    
    _hasCompleted = true;
    _hasTriggeredCompletion = true;
    
    // Update progress in backend
    await _progressService.markVideoCompleted(
      userId: userId,
      moduleId: moduleId,
      videoId: videoId,
      maxPercentage: _maxWatchPercentage,
      completedAt: DateTime.now(),
    );
    
    // Check if module is now complete
    await _checkModuleCompletion();
    
    notifyListeners();
  }
  
  // 🔍 Check if all videos in module are complete
  Future<void> _checkModuleCompletion() async {
    final moduleComplete = await _progressService.isModuleComplete(
      userId, moduleId
    );
    
    if (moduleComplete) {
      // Trigger any module completion logic
      await _progressService.markModuleCompleted(userId, moduleId);
    }
  }
  
  // 💾 Save progress to backend
  Future<void> _saveProgress() async {
    await _progressService.updateVideoProgress(
      userId: userId,
      moduleId: moduleId,
      videoId: videoId,
      position: _currentPosition,
      maxPercentage: _maxWatchPercentage,
      isPlaying: _isPlaying,
    );
  }
  
  // 📊 Track seeking behavior (for thesis analytics)
  void _trackSeek(Duration from, Duration to) {
    _watchHistory.add({
      'from': from.inMilliseconds,
      'to': to.inMilliseconds,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    } as double); // Cast for simplicity, use proper model in real app
    
    // Keep only last 100 seeks
    if (_watchHistory.length > 100) {
      _watchHistory.removeAt(0);
    }
  }
  
  // Public methods
  void play() {
    _videoController.play();
    _isPlaying = true;
    notifyListeners();
  }
  
  void pause() {
    _videoController.pause();
    _isPlaying = false;
    _saveProgress(); // Save on pause
    notifyListeners();
  }
  
  void seekTo(Duration position) {
    _videoController.seekTo(position);
  }
  
  @override
  void dispose() {
    // Save final progress before disposing
    if (_isInitialized) {
      _saveProgress();
      _videoController.removeListener(_onVideoPositionChanged);
      _videoController.dispose();
    }
    super.dispose();
  }
} */