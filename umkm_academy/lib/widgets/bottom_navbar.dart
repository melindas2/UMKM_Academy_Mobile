import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/views/course_list_screen.dart';
import 'package:umkm_academy/views/home_screen.dart';
import 'package:umkm_academy/views/profile_screen.dart';
import 'package:umkm_academy/views/seminar_list_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => BottomNavBarState();
}

class BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;
  List<Widget> pages = <Widget>[
    HomeScreen(),
    CourseListScreen(),
    SeminarListScreen(),
    /* ChangeNotifierProvider(
    create: (_) => UserProfileViewModel()..fetchUserProfile(),
    child: ProfileScreen(),
  ), */
  ProfileScreen(),
  ];
  Widget buildSvgIcon(String path, Color color) {
    return SvgPicture.asset(path, width: 24, height: 24, color: color);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
  index: _currentIndex,
  children: pages,
),
      bottomNavigationBar: Container(
        // 1. Add the top border
        decoration: BoxDecoration(
          color: AppColors.background2,
          border: Border(
            top: BorderSide(
              color: Colors.grey.withValues(alpha: 0.3), // The border color
              width: 1.0, // The thickness
            ),
          ),
        ),
        // Add padding on the top only
        child: Padding(
          padding: const EdgeInsets.only(
            top: 12.0,
          ), // Adjust this for more/less space
          child: BottomNavigationBar(
            backgroundColor: Colors
                .transparent, // Set to transparent to use Container's color
            elevation: 0, // Remove default shadow since we have a border now
            type: BottomNavigationBarType.fixed,
            currentIndex: _currentIndex,
            selectedItemColor: AppColors.selected,
            unselectedItemColor: Colors.grey,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: buildSvgIcon('assets/icon/home_icon.svg', Color(0xFF9CA3AF)),
                activeIcon: buildSvgIcon(
                  'assets/icon/home_icon.svg',
                  AppColors.selected,
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: buildSvgIcon('assets/icon/search_icon.svg', Color(0xFF9CA3AF)),
                activeIcon: buildSvgIcon(
                  'assets/icon/search_icon.svg',
                  AppColors.selected,
                ),
                label: 'Cari Pelajaran',
              ),
              BottomNavigationBarItem(
                icon: buildSvgIcon('assets/icon/seminar_icon.svg', Color(0xFF9CA3AF)),
                activeIcon: buildSvgIcon(
                  'assets/icon/seminar_icon.svg',
                  AppColors.selected,
                ),
                label: 'Cari Seminar',
              ),
              BottomNavigationBarItem(
                icon: buildSvgIcon('assets/icon/profile_icon.svg', Color(0xFF9CA3AF),),
                activeIcon: buildSvgIcon(
                  'assets/icon/profile_icon.svg',
                  AppColors.selected,
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
