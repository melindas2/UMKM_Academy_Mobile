import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/widgets/bottom_navbar.dart';
import 'package:umkm_academy/services/api_client.dart';

class UMKMAcademy extends StatelessWidget {
  const UMKMAcademy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMKM Academy',
      debugShowCheckedModeBanner: false, // removes debug banner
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

  Future<void> checkLogin() async {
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

    /* try {
    final response = await ApiClient.get('/umkm-academy/studentVerifyToken');

    if (response.statusCode == 200) {
      setState(() {
        token = savedToken;
        isLoading = false;
      });
    } else {
      // Token expired or invalid
      await prefs.remove('token');
      setState(() {
        token = null;
        isLoading = false;
      });
    }
  } catch (e) {
    // Network error or backend unreachable
    await prefs.remove('token');
    setState(() {
      token = null;
      isLoading = false;
    });
  } */
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (token != null) {
      return const BottomNavBar();
    } else {
      return const LoginScreen();
    }
  }
}
