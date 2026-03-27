import 'package:flutter/material.dart';
import 'package:umkm_academy/model/course_model.dart';
import 'package:umkm_academy/view_model/progress_view_model.dart';
import 'package:umkm_academy/widgets/pdf_widget.dart';
import 'package:umkm_academy/widgets/submit_button.dart';
import 'package:video_player/video_player.dart';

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

  @override
  void initState() {
    super.initState();
    _commentController.addListener(() {
      setState(() {});
    });

    if (widget.material.type == "video") {
      _videoController =
          VideoPlayerController.networkUrl(Uri.parse(widget.material.url))
            ..initialize().then((_) {
              setState(() {});
            });

      _videoController!.addListener(_trackProgress);
    }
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

    return Column(
      children: [
        AspectRatio(
          aspectRatio: _videoController!.value.aspectRatio,
          child: VideoPlayer(_videoController!),
        ),
        IconButton(
          icon: Icon(
            _videoController!.value.isPlaying ? Icons.pause : Icons.play_arrow,
          ),
          onPressed: () {
            setState(() {
              _videoController!.value.isPlaying
                  ? _videoController!.pause()
                  : _videoController!.play();
            });
          },
        ),
      ],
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Only show video player inline, PDF has no inline preview
            if (isVideo) _buildVideoContent(),
            if (isVideo) const SizedBox(height: 18.0),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 18.0),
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

                  // PDF button appears right below description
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
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFD9D9D9)),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          TextField(
                            controller: _commentController,
                            textAlignVertical: TextAlignVertical.top,
                            maxLines: 5,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              hintText: "Apa yang ingin kamu tanyakan?",
                              alignLabelWithHint: true,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                borderSide: const BorderSide(
                                  color: Color(0xFFD0D0D0),
                                  width: 1.0,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 5.0,
                                vertical: 8.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          SubmitButton(
                            onTap: () {
                              // Handle comment submission
                            },
                            buttonText: "Kirim komentar",
                            color: _commentController.text.isEmpty
                                ? Colors.grey
                                : Colors.black,
                          ),
                          const SizedBox(height: 10.0),
                          const Divider(
                              color: Color(0xFFD0D0D0), thickness: 2),
                          const SizedBox(height: 10.0),
                          Container(
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              border: Border.all(color: const Color(0xFFD9D9D9)),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            padding: const EdgeInsets.all(12.0),
                            child: ListView(
                              shrinkWrap: true,
                              children: const [
                                Text(
                                  "John Doe",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 4.0),
                                Text("Komentar pertama"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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