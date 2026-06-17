import 'package:flutter/material.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import '../view_model/assessment_view_model.dart';

class AssessmentTestScreen extends StatefulWidget {
  final String courseId;
  final String courseName;
  const AssessmentTestScreen({super.key, required this.courseId, required this.courseName});

  @override
  State<AssessmentTestScreen> createState() => _AssessmentTestScreenState();
}

class _AssessmentTestScreenState extends State<AssessmentTestScreen> {
  final AssessmentViewModel _vm = AssessmentViewModel();

  @override
  void initState() {
    super.initState();
    _vm.fetchAssessment(widget.courseId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Ujian Kelulusan", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),),
        /* shape: const Border(
          bottom: BorderSide(color: Color(0xFFD9D9D9), width: 1),
        ), */
      ),
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          if (_vm.isLoading) {
            return const Center(child: CircularProgressIndicator(
              color: AppColors.buttonColor,
              backgroundColor: AppColors.primary,
            ));
          }
          if (_vm.error != null) {
            return Center(child: Text("Error: ${_vm.error}"));
          }
          if (_vm.questions.isEmpty) {
            return const Center(child: Text("Tidak ada soal"));
          }
          if (_vm.isSubmitted) {
            return _buildResult();
          }
          return _buildQuestion();
        },
      ),
    );
  }

  Widget _buildQuestion() {
    final question = _vm.currentQuestion;
    final selectedAnswer = _vm.answers[question.id];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.courseName,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          Text(
            "Pertanyaan ${_vm.currentIndex + 1} dari ${_vm.questions.length}",
            style: const TextStyle(fontSize: 16),
          ),
          
          const SizedBox(height: 8),
          // progress bar
          LinearProgressIndicator(
            value: (_vm.currentIndex + 1) / _vm.questions.length,
            backgroundColor: Colors.grey[200],
            color: AppColors.buttonColor,
          ),
          const SizedBox(height: 22),
          Text(
            question.question,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 20),
          // options loop
          ...question.options.map((option) {
            final isSelected = selectedAnswer == option;
            return GestureDetector(
              onTap: () => _vm.selectAnswer(question.id, option),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.buttonColor : Colors.white,
                  border: Border.all(
                    color: isSelected ? AppColors.buttonColor : const Color(0xFFD9D9D9),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 16,
                    color: isSelected ? Colors.white : AppColors.textMain,
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 20),
          Row(
            children: [
              if (_vm.currentIndex > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _vm.previousQuestion,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0), // Adjust the radius value here
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    ),
                    child: const Text(
                        "Sebelumnya",
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                  ),
                ),
              if (_vm.currentIndex > 0) const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  onPressed: selectedAnswer == null
                      ? null // disable if no answer selected
                      : _vm.isLastQuestion
                      ? () => _vm.submitAssessment(widget.courseId, widget.courseName)
                      : _vm.nextQuestion,
                  child: Text(
                    _vm.isLastQuestion ? "Kumpulkan" : "Selanjutnya",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    final pass = _vm.pass ?? false;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              pass ? Icons.check_circle : Icons.cancel,
              color: pass ? AppColors.success : AppColors.error,
              size: 80,
            ),
            const SizedBox(height: 16),
            Text(
              pass ? "Selamat, kamu lulus!" : "Kamu belum lulus",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Skor kamu: ${_vm.score}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "Kembali",
                style: TextStyle(color: Colors.white),
              ),
            ),
            /* if (!pass) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  // reset and try again
                  _vm.fetchAssessment(widget.courseId);
                },
                child: const Text("Coba lagi"),
              ),
            ], */
          ],
        ),
      ),
    );
  }
}
