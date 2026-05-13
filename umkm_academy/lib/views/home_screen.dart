import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/model/course_model.dart';
import 'package:umkm_academy/model/seminar_model.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/date_time.dart';
import 'package:umkm_academy/utils/level_calculation.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/seminar_view_model.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/views/course_detail.dart';
import 'package:umkm_academy/views/course_history_screen.dart';
import 'package:umkm_academy/views/level_detail.dart';
import 'package:umkm_academy/views/seminar_detail.dart';
import 'package:umkm_academy/views/seminar_saya_screen.dart';
import 'package:umkm_academy/widgets/course_skeleton.dart';
import 'package:umkm_academy/widgets/seminar_skeleton.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    /*return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProfileViewModel()..fetchUserProfile(),
        ),
        ChangeNotifierProvider(
          create: (_) => CourseViewModel()..fetchCoursesHistory(),
        ),
        ChangeNotifierProvider(
          create: (_) => SeminarViewModel()..getSeminarHistory(),
        ),
      ],
      child: Builder(
        builder: (context) { */
          final userVM = context.watch<UserProfileViewModel>();
          final courseVM = context.watch<CourseViewModel>();
          final seminarVM = context.watch<SeminarViewModel>();

          /* if (userVM.isLoading && userVM.user == null) {
            return const Scaffold(
              backgroundColor: AppColors.primary,
              body: Center(child: CircularProgressIndicator(
                backgroundColor: AppColors.primary
              )),
            );
          } */

          return Scaffold(
            backgroundColor: AppColors.primary,
            body: SafeArea(
              child: RefreshIndicator(
                onRefresh: () async {
                  await Future.wait([
                    userVM.fetchUserProfile(),
                    context.read<CourseViewModel>().fetchCoursesHistory(),
                    context.read<SeminarViewModel>().getSeminarHistory(),
                  ]);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.only(left:12, right: 12, top: 30),
                  //padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // greeting
                      Text(
                        "Halo, ${userVM.user?.name}",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textMain,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 20),

                      // level card
                      _buildLevelCard(userVM),
                      const SizedBox(height: 16),

                      // riwayat belajar
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Color(0xFFD0D0D0)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSectionHeader(
                              "Riwayat belajar",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ChangeNotifierProvider(
                                          create: (_) =>
                                              CourseViewModel()
                                                ..fetchCoursesHistory(),
                                          child: const CourseHistoryScreen(),
                                        ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            courseVM.isLoading
                                ? const CourseSkeleton()
                                : _buildCourseRow(courseVM.courses),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
                      // Seminar saya
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Color(0xFFD0D0D0)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // seminar saya
                            _buildSectionHeader(
                              "Seminar saya",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ChangeNotifierProvider(
                                          create: (_) =>
                                              SeminarViewModel()
                                                ..getSeminarHistory(),
                                          child: const SeminarSayaScreen(),
                                        ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            seminarVM.isLoadingSeminar
                                ? const SeminarSkeleton()
                                : _buildSeminarList(seminarVM.seminars),
                          ],
                        ),
                      ),

                      //const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          );
        /* },
      ),
    ); */
  }

  Widget _buildLevelCard(UserProfileViewModel userVM) {
    final int currentLevel = userVM.user?.level ?? 1;
    final int totalPassed = userVM.user?.totalPassed ?? 0;
    final String progressLabel = LevelUtils.getProgressLabel(
      currentLevel,
      totalPassed,
    );

    // Segment 1 value: progress between Lvl 1 → Lvl 2
    final double segment1 = currentLevel == 1
        ? (totalPassed / LevelUtils.passedForLevel2).clamp(0.0, 1.0)
        : 1.0; // fully filled if already level 2 or 3

    // Segment 2 value: progress between Lvl 2 → Lvl 3
    final double segment2 = currentLevel == 2
        ? ((totalPassed - LevelUtils.passedForLevel2) /
                  (LevelUtils.passedForLevel3 - LevelUtils.passedForLevel2))
              .clamp(0.0, 1.0)
        : currentLevel >= 3
        ? 1.0 // fully filled if level 3
        : 0.0; // empty if still level 1

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        /* boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.2),
          spreadRadius: 1,
          blurRadius: 2,
          offset: const Offset(0, 2),
        ),
      ], */
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row ───────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Level $currentLevel",
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider(
                        create: (_) =>
                            UserProfileViewModel()..fetchUserProfile(),
                        child: const LevelDetailScreen(),
                      ),
                    ),
                  );
                },
                child: Text(
                  "Lihat detail",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.buttonColor3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          // ── Progress label ────────────────────────────
          Text(
            progressLabel,
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),

          const SizedBox(height: 16),

          // ── Segmented progress bar ────────────────────
          // ── Segmented progress bar ────────────────────
          Row(
            children: [
              Text(
                "Lvl 1",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.buttonColor,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 8),

              // Segment 1
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(
                    value: segment1,
                    minHeight: 14,
                    backgroundColor: AppColors.secondary,
                    color: AppColors.buttonColor,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Text(
                "Lvl 2",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.buttonColor,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 8),

              // Segment 2
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(
                    value: segment2,
                    minHeight: 14,
                    backgroundColor: AppColors.secondary,
                    color: const Color(0xFF6EB5E5),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Text(
                "Lvl 3",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.buttonColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {required VoidCallback onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            "Lihat semua",
            style: TextStyle(
              fontSize: 16,
              color: AppColors.buttonColor3,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCourseRow(List<CourseModel> courses) {
    if (courses.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: Text(
            "Riwayat belajar belum ada",
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }
    final limitedCourses = courses.take(4).toList();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: limitedCourses.map((course) {
          final isOngoing = course.isPass != true;

          return Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChangeNotifierProvider(
                      create: (_) =>
                          CourseViewModel()..fetchCourseById(course.id),
                      child: CourseDetailScreen(courseId: course.id),
                    ),
                  ),
                );
              },
              child: SizedBox(
                width: 150,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: Image.network(
                        course.image ?? '',
                        height: 100,
                        width: 150,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            'assets/default_course.jpg',
                            height: 100,
                            width: 150,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      course.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      isOngoing ? "Sedang berlangsung" : "Lulus",
                      style: TextStyle(
                        color: isOngoing ? Colors.orange : Colors.green,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSeminarList(List<SeminarModel> seminars) {
    if (seminars.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: Text(
            "Seminar belum ada",
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }
    final sortedSeminars = [...seminars]
      ..sort(
        (a, b) => (a.dateTime ?? DateTime(2100)).compareTo(
          b.dateTime ?? DateTime(2100),
        ),
      );

    final limitedSeminars = sortedSeminars.take(3).toList();
    return Column(
      children: limitedSeminars.map((seminar) {
        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChangeNotifierProvider(
                  create: (_) =>
                      SeminarViewModel()..fetchSeminarById(seminar.seminarId),
                  child: SeminarDetailScreen(seminarId: seminar.seminarId),
                ),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                // DATE BOX
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: AppColors.buttonColor3,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        seminar.dateTime != null
                            ? seminar.dateTime!.day.toString()
                            : "-",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        seminar.dateTime != null
                            ? getMonthName(seminar.dateTime!.month)
                            : "-",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                // DETAILS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        seminar.seminarName ?? "-",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${seminar.locationCity ?? ''} • ${getFormattedTime(seminar.dateTime)} WIB",
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
