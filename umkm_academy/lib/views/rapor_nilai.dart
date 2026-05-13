import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';

class RaporNilaiScreen extends StatefulWidget {
  const RaporNilaiScreen({super.key});

  @override
  State<RaporNilaiScreen> createState() => _RaporNilaiState();
}

class _RaporNilaiState extends State<RaporNilaiScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch the scores when the screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CourseViewModel>(context, listen: false).fetchUserScore();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text("Rapor Nilai", style:TextStyle(fontSize: 16, fontWeight: FontWeight.w600),),
        backgroundColor: AppColors.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Consumer<CourseViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator(
              color: AppColors.buttonColor,
              backgroundColor: AppColors.primary,
            ));
          }

          if (viewModel.error != null) {
            return Center(child: Text("Error: ${viewModel.error}"));
          }

          // Replace this with your actual list of scores from the UserProfileModel
          // Example: final scores = viewModel.user?.scores ?? [];
          final scores = viewModel.courses;

          if (scores.isEmpty) {
            return const Center(child: Text("Belum ada nilai yang tersedia."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: scores.length,
            itemBuilder: (context, index) {
              final item = scores[index];
              return _buildScoreCard(
                courseName: item.name,
                score: item.userScore ?? 0,
                isPassed: item.isPass ?? false,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildScoreCard({
    required String courseName,
    required int score,
    required bool isPassed,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isPassed ? Colors.green.withValues(alpha:0.3) : Colors.red.withValues(alpha:0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          // Left: Score Indicator
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: isPassed ? Colors.green.shade50 : Colors.red.shade50,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "$score",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: isPassed ? Colors.green.shade700 : Colors.red.shade700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Center: Text info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  courseName,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  isPassed ? "Lulus" : "Belum Lulus",
                  style: TextStyle(
                    color: isPassed ? Colors.green.shade600 : Colors.red.shade600,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          // Right: Status Icon
          Icon(
            isPassed ? Icons.check_circle : Icons.error_outline,
            color: isPassed ? Colors.green : Colors.red,
          ),
        ],
      ),
    );
  }
}