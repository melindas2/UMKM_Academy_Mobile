import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/views/edit_password_screen.dart';
import 'package:umkm_academy/views/edit_profile_screeen.dart';
import 'package:umkm_academy/views/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> logout(BuildContext context) async {
    const storage = FlutterSecureStorage();
    await storage.delete(key: 'token');

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50.0, left: 25.0, right: 25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    logout(context);
                    // Handle "edit profil" tap
                    /* Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(),
                      ),
                    ); */
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 7.0,
                    children: [
                      Icon(
                        Icons.logout,
                        size: 30.0,
                        color: Colors.red,
                        semanticLabel: 'Logout Button',
                      ),
                      Text(
                        "Logout",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40.0),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: SizedBox(
                    width: 120,
                    height: 120,
                    child: Image.network(
                      "https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Foxy Bara",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  "Level 1",
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                ),
                const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        // Handle "edit profil" tap
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfileScreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.only(left: 7.0, right: 7.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Edit Profil",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              size: 40.0,
                              color: Colors.grey,
                              weight: 2.0,
                              semanticLabel: 'Edit Profile Icon',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      //Text("Ediit"),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.grey, width: 2.0),
                        ),
                      ),
                    ),
                    SizedBox(height: 25),
                    InkWell(
                      onTap: () {
                        // Handle "Lihat semua" tap
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditPasswordScreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.only(left: 7.0, right: 7.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Ubah Password",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              size: 40.0,
                              color: Colors.grey,
                              weight: 2.0,
                              semanticLabel: 'Edit Profile Icon',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.grey, width: 2.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
