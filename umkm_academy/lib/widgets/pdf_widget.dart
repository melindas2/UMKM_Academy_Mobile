import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';

class PDFViewerWidget extends StatefulWidget {
  final String url;
  final VoidCallback onLoaded;
  const PDFViewerWidget({super.key, required this.url, required this.onLoaded});

  @override
  State<PDFViewerWidget> createState() => _PDFViewerWidgetState();
}

class _PDFViewerWidgetState extends State<PDFViewerWidget> {
  String? localPath;
  bool isLoading = true;
  String? error;

  //PDFViewController? _pdfController;
  int _currentPage = 0;
  int _totalPages = 0;
  final TransformationController _transformController =
      TransformationController();

  @override
  void initState() {
    super.initState();
    _downloadPDF();
  }

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  Future<void> _downloadPDF() async {
    try {
      final dir = await getTemporaryDirectory();
      final filePath = '${dir.path}/temp.pdf';

      ///print("Downloading PDF from: ${widget.url}");
      await Dio().download(widget.url, filePath);

      ///print("PDF downloaded to: $filePath");
      ///final file = File(filePath);
      /* print("File exists: ${file.existsSync()}");
      print("File size: ${file.lengthSync()} bytes"); */
      setState(() {
        localPath = filePath;
        isLoading = false;
      });
    } catch (e) {
      ///print("PDF download error: $e");
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  /* void _zoomIn() {
    final current = _transformController.value.clone();
    current.scaleByDouble(1.25, 1.25, 1.0, 1.0);
    _transformController.value = current;
  } */

  /* void _zoomOut() {
    final Matrix4 current = _transformController.value.clone();
    // Prevent zooming out below 1x (original size)
    final double currentScale = current.getMaxScaleOnAxis();
    if (currentScale <= 1.0) return;
    current.scaleByDouble(0.8, 0.8, 1.0, 1.0);
    _transformController.value = current;
  }

  void _zoomReset() {
    _transformController.value = Matrix4.identity();
  } */

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: AppColors.buttonColor,
                backgroundColor: AppColors.primary,
              ),
              SizedBox(height: 12),
              Text("Memuat PDF..."),
            ],
          ),
        ),
      );
    }

    if (error != null) {
      return Scaffold(body: Center(child: Text("Gagal memuat PDF: $error")));
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          "Materi PDF",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        shape: const Border(
          bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
        ),
      ),
      body: Stack(
        children: [
          // PDF with pinch-to-zoom
          PDFView(
            filePath: localPath!,
            enableSwipe: true,
            swipeHorizontal: false, // vertical scroll
            autoSpacing: true,
            pageFling: true, // allow smooth scrolling
            fitPolicy: FitPolicy.BOTH,
            onRender: (pages) {
              setState(() {
                _totalPages = pages ?? 0;
              });
              widget.onLoaded();
            },
            /* onViewCreated: (controller) {
              setState(() => _pdfController = controller);
            }, */
            onPageChanged: (page, _) {
              setState(() => _currentPage = page ?? 0);
            },
          ),

          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Halaman ${_currentPage + 1} dari $_totalPages",
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          ),

          // Zoom control buttons
          /* Positioned(
            bottom: 24,
            right: 16,
            child: Column(
              children: [
                FloatingActionButton.small(
                  backgroundColor: AppColors.buttonColor,
                  heroTag: 'zoom_in',
                  tooltip: 'Zoom In',
                  onPressed: _zoomIn,
                  child: const Icon(Icons.zoom_in, color: Colors.white),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  backgroundColor: AppColors.buttonColor,
                  heroTag: 'zoom_out',
                  tooltip: 'Zoom Out',
                  onPressed: _zoomOut,
                  child: const Icon(Icons.zoom_out, color: Colors.white),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  backgroundColor: AppColors.buttonColor,
                  heroTag: 'zoom_reset',
                  tooltip: 'Reset Zoom',
                  onPressed: _zoomReset,
                  child: const Icon(Icons.zoom_out_map, color: Colors.white),
                ),
              ],
            ),
          ), */
        ],
      ),
    );
  }
}
