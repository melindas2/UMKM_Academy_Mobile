import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/level_calculation.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';

class LevelDetailScreen extends StatelessWidget {
  const LevelDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userVM = context.watch<UserProfileViewModel>();
    final int currentLevel = userVM.user?.level ?? 1;
    final int totalPassed = userVM.user?.totalPassed ?? 0;
/*  */
    return Scaffold(
      backgroundColor: AppColors.primary,
      //backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Detail Level", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ── Summary card ─────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF185FA5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Level saat ini",
                        style: TextStyle(fontSize: 13, color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Level $currentLevel",
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        "Kursus lulus",
                        style: TextStyle(fontSize: 13, color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "$totalPassed / ${LevelUtils.passedForLevel3}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Level 1 card ─────────────────────────
            _LevelCard(
              level: 1,
              title: "Level 1",
              subtitle: "Pemula",
              isReached: currentLevel >= 1,
              isCurrent: currentLevel == 1,
              requirement: "Mulai dari awal — tidak perlu syarat",
            ),

            const SizedBox(height: 12),

            // ── Level 2 card ─────────────────────────
            _LevelCard(
              level: 2,
              title: "Level 2",
              subtitle: "Berkembang",
              isReached: currentLevel >= 2,
              isCurrent: currentLevel == 2,
              requirement:
                  "Selesaikan ${LevelUtils.passedForLevel2} kursus untuk naik ke Level 2",
              showProgress: currentLevel == 1,
              progressValue:
                  (totalPassed / LevelUtils.passedForLevel2).clamp(0.0, 1.0),
              progressLabel:
                  "$totalPassed / ${LevelUtils.passedForLevel2} kursus",
            ),

            const SizedBox(height: 12),

            // ── Level 3 card ─────────────────────────
            _LevelCard(
              level: 3,
              title: "Level 3",
              subtitle: "Mahir",
              isReached: currentLevel >= 3,
              isCurrent: currentLevel == 3,
              requirement:
                  "Selesaikan ${LevelUtils.passedForLevel3} kursus total untuk naik ke Level 3",
              showProgress: currentLevel == 2,
              progressValue: ((totalPassed - LevelUtils.passedForLevel2) /
                      (LevelUtils.passedForLevel3 - LevelUtils.passedForLevel2))
                  .clamp(0.0, 1.0),
              progressLabel:
                  "$totalPassed / ${LevelUtils.passedForLevel3} kursus",
            ),
          ],
        ),
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  final int level;
  final String title;
  final String subtitle;
  final bool isReached;
  final bool isCurrent;
  final String requirement;
  final bool showProgress;
  final double progressValue;
  final String progressLabel;

  const _LevelCard({
    required this.level,
    required this.title,
    required this.subtitle,
    required this.isReached,
    required this.isCurrent,
    required this.requirement,
    this.showProgress = false,
    this.progressValue = 0.0,
    this.progressLabel = '',
  });

  @override
  Widget build(BuildContext context) {
    final Color badgeBg = isReached
        ? const Color(0xFFEAF3DE)
        : const Color(0xFFE6F1FB);
    final Color badgeText = isReached
        ? const Color(0xFF27500A)
        : const Color(0xFF0C447C);

    final String pillLabel = isReached ? "Tercapai" : "Belum tercapai";
    final Color pillBg = isReached
        ? const Color(0xFFEAF3DE)
        : const Color(0xFFF0F0F0);
    final Color pillText = isReached
        ? const Color(0xFF27500A)
        : Colors.grey;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isCurrent
              ? const Color(0xFF185FA5)
              : const Color(0xFFE0E0E0),
          width: isCurrent ? 1.5 : 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: badgeBg,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "$level",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: badgeText,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: pillBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  pillLabel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: pillText,
                  ),
                ),
              ),
            ],
          ),

          // Progress bar
          if (showProgress) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progressValue,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFF0F0F0),
                      color: const Color(0xFF6EB5E5),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  progressLabel,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],

          const SizedBox(height: 8),

          // Requirement row
          Row(
            children: [
              Icon(
                isReached
                    ? Icons.check_circle_outline_rounded
                    : Icons.info_outline_rounded,
                size: 14,
                color: isReached ? const Color(0xFF3B6D11) : Colors.grey,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  requirement,
                  style: TextStyle(
                    fontSize: 13,
                    color: isReached
                        ? const Color(0xFF3B6D11)
                        : Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}