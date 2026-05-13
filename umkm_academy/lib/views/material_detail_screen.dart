import 'package:flutter/material.dart';
import 'package:umkm_academy/model/course_model.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/comment_view_model.dart';
import 'package:umkm_academy/view_model/progress_view_model.dart';
import 'package:umkm_academy/widgets/comment_item_widget.dart';
import 'package:umkm_academy/widgets/pdf_widget.dart';
import 'package:umkm_academy/widgets/submit_button.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/services.dart';

class MaterialDetailScreen extends StatefulWidget {
  final MaterialModel material;
  final String courseId;
  final String moduleId;

  const MaterialDetailScreen({
    super.key,
    required this.material,
    required this.courseId,
    required this.moduleId,
  });

  @override
  State<MaterialDetailScreen> createState() => _MaterialDetailScreenState();
}

class _MaterialDetailScreenState extends State<MaterialDetailScreen> {
  VideoPlayerController? _videoController;
  double watchedPercentage = 0;
  final _progressVm = ProgressViewModel();
  final _commentController = TextEditingController();
  final _commentVm = CommentViewModel();

  @override
  void initState() {
    super.initState();
    _commentController.addListener(() {
      setState(() {});
    });

    // Fetch data when the screen opens
    _commentVm.fetchComments(
      widget.courseId,
      widget.moduleId,
      widget.material.id,
    );

    if (widget.material.type == "video") {
      _videoController =
          VideoPlayerController.networkUrl(Uri.parse(widget.material.url))
            ..initialize().then((_) {
              setState(() {});
            });

      _videoController!.addListener(_trackProgress);
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  void _trackProgress() {
    if (_videoController == null || !_videoController!.value.isInitialized) {
      return;
    }

    final position = _videoController!.value.position;
    final duration = _videoController!.value.duration;

    if (duration.inSeconds == 0) return;

    watchedPercentage = position.inSeconds / duration.inSeconds;

    if (watchedPercentage >= 0.8 &&
        !_progressVm.isAlreadyCompleted(widget.material.id)) {
      _progressVm.markCompleted(
        courseId: widget.courseId,
        moduleId: widget.moduleId,
        materialId: widget.material.id,
      );
    }
  }

  void _openPDF() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PDFViewerWidget(
          url: widget.material.url,
          onLoaded: () {
            if (!_progressVm.isAlreadyCompleted(widget.material.id)) {
              _progressVm.markCompleted(
                courseId: widget.courseId,
                moduleId: widget.moduleId,
                materialId: widget.material.id,
              );
            }
          },
        ),
      ),
    );
  }

  void _openFullscreen() {
    // Force landscape
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _FullscreenVideoPlayer(controller: _videoController!),
      ),
    ).then((_) {
      // Restore portrait when user exits fullscreen
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    });
  }

  /* void _handlePostComment() async {
    if (_commentController.text.trim().isEmpty) return;

    await _commentVm.postComment(
      courseId: widget.courseId,
      moduleId: widget.moduleId,
      materialId: widget.material.id,
      text: _commentController.text,
    );

    if (_commentVm.error == null) {
      _commentController.clear();
      FocusScope.of(context).unfocus();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_commentVm.error!)));
    }
  } */

  void _showReplySheet(BuildContext context, String parentId) {
    final TextEditingController replyController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SizedBox(
                  width: 40,
                  child: Divider(thickness: 4, color: Colors.grey),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Balas Komentar",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 14),

              TextField(
                controller: replyController,
                autofocus: true,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Tulis balasan...",
                  filled: true,
                  fillColor: const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.buttonColor),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    if (replyController.text.trim().isEmpty) return;

                    await _commentVm.postReply(
                      parentCommentId: parentId,
                      courseId: widget.courseId,
                      moduleId: widget.moduleId,
                      materialId: widget.material.id,
                      text: replyController.text,
                    );

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    "Kirim Balasan",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _videoController?.removeListener(_trackProgress);
    _videoController?.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Widget _buildVideoContent() {
    if (_videoController == null || !_videoController!.value.isInitialized) {
      return AspectRatio(
        aspectRatio: 16 / 9, // Standard video ratio
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black, // The "Black Placeholder"
            //borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: Colors.white, // White spinner looks better on black
            ),
          ),
        ),
      );
    }

    final size = MediaQuery.of(context).size;
    final isLandscape = size.width > size.height;

    // Use LayoutBuilder so the video never exceeds its parent's actual width
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;
        final videoH = maxW / _videoController!.value.aspectRatio;

        return Center(
          child: SizedBox(
            width: maxW,
            child: Column(
              children: [
                SizedBox(
                  width: maxW,
                  height: isLandscape
                      ? (size.height * 0.5).clamp(0, videoH)
                      : videoH,
                  child: Container(
                    decoration: BoxDecoration(
                      //color: Colors.blueGrey[100],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: VideoPlayer(_videoController!),
                  ),
                ),
                VideoProgressIndicator(
                  _videoController!,
                  allowScrubbing: true,
                  padding: const EdgeInsets.symmetric(vertical: 0),
                  colors: const VideoProgressColors(
                    playedColor: Colors.red,
                    bufferedColor: Colors.grey,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.buttonColor,
                    //borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        color: AppColors.background,
                        icon: Icon(
                          _videoController!.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                        ),
                        onPressed: () {
                          setState(() {
                            _videoController!.value.isPlaying
                                ? _videoController!.pause()
                                : _videoController!.play();
                          });
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.replay_5),
                        color: AppColors.background,
                        onPressed: () {
                          final pos = _videoController!.value.position;
                          final newPos = pos - const Duration(seconds: 5);
                          _videoController!.seekTo(
                            newPos < Duration.zero ? Duration.zero : newPos,
                          );
                        },
                      ),

                      IconButton(
                        color: AppColors.background,
                        icon: const Icon(Icons.forward_5),
                        onPressed: () {
                          final pos = _videoController!.value.position;
                          final newPos = pos + const Duration(seconds: 5);
                          _videoController!.seekTo(newPos);
                        },
                      ),
                      const Spacer(), // Pushes the timer to the right

                      ValueListenableBuilder(
                        valueListenable: _videoController!,
                        builder: (context, VideoPlayerValue value, child) {
                          return Text(
                            "${_formatDuration(value.position)} / ${_formatDuration(value.duration)}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.background,
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8.0),
                      IconButton(
                        color: AppColors.background,
                        icon: const Icon(Icons.fullscreen),
                        onPressed: _openFullscreen,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPDF = widget.material.type == "pdf";
    final isVideo = widget.material.type == "video";

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          "Detail Materi",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      // 1. Keep the outer ListView to handle rotation and scrolling
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                if (isVideo) _buildVideoContent(),
                if (isVideo) const SizedBox(height: 18.0),

                // 2. REMOVED Expanded and inner ListView.
                // We use a Column because we are already inside a scrollable ListView.
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.material.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      widget.material.description,
                      style: const TextStyle(fontSize: 16),
                    ),

                    if (isPDF) ...[
                      const SizedBox(height: 16.0),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _openPDF,
                          icon: const Icon(Icons.picture_as_pdf),
                          label: const Text("Lihat PDF"),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14.0),
                            backgroundColor: AppColors.buttonColor,
                            foregroundColor: Colors.white, // icon & text color
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 22.0),
                    const Text(
                      "Komentar & Pertanyaan",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    const Text(
                      "Punya pertanyaan? Silahkan bertanya disini",
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8.0),

                    // Comment Box
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFD9D9D9)),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            TextField(
                              controller: _commentController,
                              maxLines: 5,
                              decoration: InputDecoration(
                                hintText: "Apa yang ingin kamu tanyakan?",
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD0D0D0),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide: const BorderSide(
                                    color: Color(
                                      0xFFD0D0D0,
                                    ), // or your app's primary color
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10.0),
                            SubmitButton(
                              // Wrap the async call in a regular anonymous function
                              onTap:
                                  (_commentController.text.isEmpty ||
                                      _commentVm.isPosting)
                                  ? null
                                  : () {
                                      // This inner function handles the async work
                                      Future<void> handlePost() async {
                                        await _commentVm.postComment(
                                          courseId: widget.courseId,
                                          moduleId: widget.moduleId,
                                          materialId: widget.material.id,
                                          text: _commentController.text,
                                        );

                                        if (!context.mounted) return;

                                        if (_commentVm.error == null) {
                                          _commentController.clear();
                                          FocusScope.of(context).unfocus();
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(_commentVm.error!),
                                            ),
                                          );
                                        }
                                      }

                                      handlePost(); // Execute the async logic
                                    },
                              buttonText: _commentVm.isPosting
                                  ? "Mengirim..."
                                  : "Kirim Pertanyaan",
                              color: _commentController.text.isEmpty
                                  ? Colors.grey
                                  : AppColors.buttonColor,
                            ),
                            const SizedBox(height: 10.0),
                            const Divider(
                              color: Color(0xFFD0D0D0),
                              thickness: 1,
                            ),
                            const SizedBox(height: 10.0),

                            ListenableBuilder(
                              listenable: _commentVm,
                              builder: (context, _) {
                                if (_commentVm.isFetching) {
                                  return const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.buttonColor,
                                      backgroundColor: AppColors.primary,
                                    ),
                                  );
                                }

                                if (_commentVm.comments.isEmpty) {
                                  return const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 20),
                                    child: Center(
                                      child: Text("Belum ada komentar."),
                                    ),
                                  );
                                }

                                return Column(
                                  children: _commentVm.comments.map((comment) {
                                    return CommentItem(
                                      comment: comment,
                                      onReplyTap: (id) =>
                                          _showReplySheet(context, id),
                                      onLoadMoreReplies: (id) {
                                        _commentVm.fetchMoreReplies(id);
                                      },
                                    ); // Extract for cleaner code
                                  }).toList(),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FullscreenVideoPlayer extends StatelessWidget {
  final VideoPlayerController controller;

  const _FullscreenVideoPlayer({required this.controller});

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    return "${twoDigits(duration.inMinutes.remainder(60))}:${twoDigits(duration.inSeconds.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Video fills the screen
            Center(
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: VideoPlayer(controller),
              ),
            ),

            // Controls overlay at the bottom
            Container(
              color: Colors.black54,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  VideoProgressIndicator(
                    controller,
                    allowScrubbing: true,
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    colors: const VideoProgressColors(
                      playedColor: Colors.red,
                      bufferedColor: Colors.grey,
                    ),
                  ),
                  Row(
                    children: [
                      ValueListenableBuilder(
                        valueListenable: controller,
                        builder: (_, value, __) => IconButton(
                          icon: Icon(
                            value.isPlaying ? Icons.pause : Icons.play_arrow,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            value.isPlaying
                                ? controller.pause()
                                : controller.play();
                          },
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.replay_5, color: Colors.white),
                        onPressed: () {
                          final pos = controller.value.position;
                          final newPos = pos - const Duration(seconds: 5);
                          controller.seekTo(
                            newPos < Duration.zero ? Duration.zero : newPos,
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.forward_5, color: Colors.white),
                        onPressed: () {
                          final pos = controller.value.position;
                          controller.seekTo(pos + const Duration(seconds: 5));
                        },
                      ),
                      const Spacer(),
                      ValueListenableBuilder(
                        valueListenable: controller,
                        builder: (_, value, __) => Text(
                          "${_formatDuration(value.position)} / ${_formatDuration(value.duration)}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      // Exit fullscreen button
                      IconButton(
                        icon: const Icon(
                          Icons.fullscreen_exit,
                          color: Colors.white,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
