import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/views/course_history_screen.dart';
import 'package:umkm_academy/views/course_list_screen.dart';

final List<Map<String, dynamic>> courses = [
  {
    "id": "1",
    "imageUrl":
        "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
    "text2": "Digital Marketing I",
    "status": "ongoing", 
  },
  {
    "id": "2",
    "imageUrl":
        "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
    "text2": "Pengelolaan Keuang Uang II",
    "status": "ongoing", 
  },
];

final List<Map<String, dynamic>> seminars = [
  {
    "day": "12",
    "month": "Apr",
    "title": "Workshop Digital Marketing",
    "location": "Kab. Tangerang",
    "time": "09.00 WIB",
  },
  {
    "day": "20",
    "month": "Apr",
    "title": "Workshop Finance",
    "location": "Kab. Tangerang",
    "time": "10.00 WIB",
  },
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProfileViewModel()..fetchUserProfile(),
        ),
      ],
      child: Builder(
        builder: (context) {
          final userVM = context.watch<UserProfileViewModel>();

          if (userVM.isLoading && userVM.user == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return Scaffold(
            backgroundColor: AppColors.primary,
            body: SafeArea(
              child: RefreshIndicator(
                onRefresh: () async {
                  await userVM.fetchUserProfile();
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(12.0),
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
                      ),
                      const SizedBox(height: 16),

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
                            _buildCourseRow(),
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
                                // navigate to full seminar list
                              },
                            ),
                            const SizedBox(height: 12),
                            _buildSeminarList(),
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
        },
      ),
    );
  }

  Widget _buildLevelCard(userVM) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2), // Shadow color
            spreadRadius: 1, // How much the shadow expands
            blurRadius: 2, // How "blurry" the shadow is
            offset: Offset(0, 2), // Position (x, y) - moves shadow 4px down
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Level ${userVM.user?.level ?? 1}",
            style: TextStyle(
              color: AppColors.textMain,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Lulus ${userVM.user?.totalPassed} dari 5 pelajaran",
                style: TextStyle(fontSize: 16, color: AppColors.textMain),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 0.4,
            minHeight: 27,
            backgroundColor: Colors.grey[300],
            color: Color(0xFF6EB5E5),
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Lvl 1",
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              Text(
                "Lvl 2",
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    10.0,
                  ), // Adjust the number for roundness
                ),
                side: BorderSide(
                  color: Color(0xFF000000),
                  width: 1,
                ), // Optional: change border color/width
              ),
              onPressed: () {},
              child: const Text(
                "Lihat Detail",
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
          ),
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
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            "Lihat semua",
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }

  Widget _buildCourseRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 12,
        children: courses.map((course) {
          final isOngoing = course["status"] == "ongoing";
          return SizedBox(
            width: 150,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    course["imageUrl"],
                    height: 90,
                    width: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    // Adjust 40.0 based on your font size (usually 2 lines of 16px text + padding)
                    minHeight: 47.0,
                  ),
                  child: Text(
                    course["text2"],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 10,
                      color: isOngoing ? Colors.orange : Colors.blue,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isOngoing ? "Sedang berlangsung" : "Lulus",
                      style: TextStyle(
                        fontSize: 11,
                        color: isOngoing ? Colors.orange : Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSeminarList() {
    return Column(
      children: seminars.map((seminar) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              // date badge
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.buttonColor3,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      seminar["day"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      seminar["month"],
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // title and location
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      seminar["title"],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${seminar["location"]} · ${seminar["time"]}",
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
