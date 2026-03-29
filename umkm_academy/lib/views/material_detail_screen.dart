import 'package:flutter/material.dart';
import 'package:umkm_academy/model/course_model.dart';
import 'package:umkm_academy/view_model/comment_view_model.dart';
import 'package:umkm_academy/view_model/progress_view_model.dart';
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
    if (_videoController == null || !_videoController!.value.isInitialized)
      return;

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

  @override
  void dispose() {
    _videoController?.removeListener(_trackProgress);
    _videoController?.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Widget _buildVideoContent() {
    if (_videoController == null || !_videoController!.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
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
                  child: VideoPlayer(_videoController!),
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
                  color: Colors.blueGrey[100],
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.replay_5),
                        onPressed: () {
                          final pos = _videoController!.value.position;
                          final newPos = pos - const Duration(seconds: 5);
                          _videoController!.seekTo(
                            newPos < Duration.zero ? Duration.zero : newPos,
                          );
                        },
                      ),
                      IconButton(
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
                        icon: const Icon(Icons.forward_5),
                        onPressed: () {
                          final pos = _videoController!.value.position;
                          final newPos = pos + const Duration(seconds: 5);
                          _videoController!.seekTo(newPos);
                        },
                      ),
                      const Spacer(), // Pushes the timer to the right

                      Text(
                        "${_formatDuration(_videoController!.value.position)} / ${_formatDuration(_videoController!.value.duration)}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      IconButton(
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
      appBar: AppBar(
        title: const Text("Detail Materi"),
        shape: const Border(
          bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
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
                        child: OutlinedButton.icon(
                          onPressed: _openPDF,
                          icon: const Icon(Icons.picture_as_pdf),
                          label: const Text("Lihat PDF"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14.0),
                            side: const BorderSide(color: Colors.black),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 22.0),
                    const Text(
                      "Komentar",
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
                                  : Colors.black,
                            ),
                            const SizedBox(height: 10.0),
                            const Divider(
                              color: Color(0xFFD0D0D0),
                              thickness: 2,
                            ),
                            const SizedBox(height: 10.0),

                            ListenableBuilder(
                              listenable: _commentVm,
                              builder: (context, _) {
                                if (_commentVm.isFetching) {
                                  // ← was isLoading
                                  return const Center(
                                    child: CircularProgressIndicator(),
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
                                    return Container(
                                      margin: const EdgeInsets.only(
                                        bottom: 12.0,
                                      ),
                                      alignment: Alignment.centerLeft,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: const Color(0xFFD9D9D9),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          8.0,
                                        ),
                                      ),
                                      padding: const EdgeInsets.all(12.0),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Commenter Profile Picture
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              100,
                                            ),
                                            child: SizedBox(
                                              height: 40,
                                              width: 40,
                                              child:
                                                  comment.commenterPhoto != null
                                                  ? Image.network(
                                                      comment.commenterPhoto!,
                                                      fit: BoxFit.cover,
                                                    )
                                                  : const Icon(
                                                      Icons.account_circle,
                                                      size: 40,
                                                    ),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  comment.commenterName,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 4.0),
                                                Text(comment.comment),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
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
