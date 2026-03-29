import 'package:flutter/material.dart';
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
    ProfileScreen(),
  ];
  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
      type: BottomNavigationBarType.fixed, // Add this line
  currentIndex: _currentIndex,
  selectedItemColor: Colors.blue, // Good practice to define this
  unselectedItemColor: Colors.grey,
  onTap: (index) {
    setState(() {
      _currentIndex = index;
    });
  },
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Cari Pelajaran'),
        BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Cari Seminar'),
        BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Profile'),
      ],
      /* currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      }, */
    )
    ); 
  }
}