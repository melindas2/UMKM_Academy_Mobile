import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/seminar_view_model.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/widgets/bottom_navbar.dart';
import 'package:umkm_academy/services/api_client.dart';

class UMKMAcademy extends StatelessWidget {
  const UMKMAcademy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMKM Academy',
      //debugShowCheckedModeBanner: false, // removes debug banner
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Poppins'),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  String? token;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  /* Future<void> checkLogin() async {
    await Future.delayed(const Duration(milliseconds: 100));
    const storage = FlutterSecureStorage();
    //final prefs = await SharedPreferences.getInstance();
    final savedToken = await storage.read(key: 'token');

    if (savedToken == null) {
      setState(() {
        token = null;
        isLoading = false;
      });
      return;
    }

    final isValid = await ApiClient.verifyToken();

    if (isValid) {
      setState(() {
        token = savedToken;
        isLoading = false;
      });
    } else {
      await storage.delete(key: 'token');
      setState(() {
        token = null;
        isLoading = false;
      });
    }
  } */

 Future<void> checkLogin() async {
  try {
    const storage = FlutterSecureStorage();

    final savedToken = await storage.read(key: 'token');

    if (savedToken == null) {
      setState(() {
        token = null;
        isLoading = false;
      });
      return;
    }

    final isValid = await ApiClient.verifyToken();

    if (!mounted) return;

    if (isValid) {
      setState(() {
        token = savedToken;
        isLoading = false;
      });
    } else {
      await storage.deleteAll();

      setState(() {
        token = null;
        isLoading = false;
      });
    }
  } catch (e) {
    print("checkLogin error: $e");

    if (!mounted) return;

    setState(() {
      token = null;
      isLoading = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(child: CircularProgressIndicator(
        backgroundColor: AppColors.primary,
        color: AppColors.buttonColor,
      )));
    }

    if (token != null) {
      return MultiProvider(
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
        child: const BottomNavBar(),
      );
    } else {
      return const LoginScreen();
    }
  }
}
