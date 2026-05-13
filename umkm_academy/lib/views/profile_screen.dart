import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/course_view_model.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/views/edit_password_screen.dart';
import 'package:umkm_academy/views/edit_penghasilan_screen.dart';
import 'package:umkm_academy/views/edit_profile_screeen.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/views/rapor_nilai.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return '?';
  }

  Future<void> _logout(BuildContext context) async {
    const storage = FlutterSecureStorage();
    await storage.delete(key: 'token');
    if (!context.mounted) return;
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
      body: Consumer<UserProfileViewModel>(
        builder: (context, vm, child) {
          final user = vm.user;

          return SafeArea(
            child: RefreshIndicator(
              // ← wrap here
              onRefresh: () async {
                await vm.fetchUserProfile(); // ← reload profile data
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    // ── Header card ──────────────────────────────
                    Container(
                      width: double.infinity,
                      color: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Column(
                        children: [
                          // Avatar
                          CircleAvatar(
                            radius: 45,
                            backgroundColor: AppColors.secondary,
                            backgroundImage:
                                (user?.profilePicture != null &&
                                    user!.profilePicture!.isNotEmpty)
                                ? NetworkImage(user.profilePicture!)
                                : null,
                            child:
                                (user?.profilePicture == null ||
                                    user!.profilePicture!.isEmpty)
                                ? Text(
                                    user != null
                                        ? _getInitials(user.name)
                                        : '?',
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.buttonColor,
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(height: 12),
                          // Name
                          vm.isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 120,
                                  child: LinearProgressIndicator(),
                                )
                              : Text(
                                  user?.name ?? '-',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                          const SizedBox(height: 6),
                          // Level badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFFE0EAF0),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Level ${user?.level ?? '-'}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.buttonColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ── Menu items ───────────────────────────────
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          _MenuCard(
                            items: [
                              _MenuItem(
                                icon: Icons.person_outline_rounded,
                                iconBg: const Color(0xFFE6F1FB),
                                iconColor: const Color(0xFF185FA5),
                                label: 'Edit Profil',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ChangeNotifierProvider.value(
                                            value: context
                                                .read<UserProfileViewModel>(),
                                            child: const EditProfileScreen(),
                                          ),
                                    ),
                                  );
                                },
                              ),
                              _MenuItem(
                                icon: Icons.account_balance_wallet_outlined,
                                iconBg: const Color(0xFFE6F1FB),
                                iconColor: const Color(0xFF185FA5),
                                label: 'Edit Penghasilan',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ChangeNotifierProvider.value(
                                            value: context
                                                .read<UserProfileViewModel>(),
                                            child:
                                                const EditPenghasilanScreen(),
                                          ),
                                    ),
                                  );
                                },
                              ),
                              _MenuItem(
                                icon: Icons.lock_outline_rounded,
                                iconBg: const Color(0xFFEAF3DE),
                                iconColor: const Color(0xFF3B6D11),
                                label: 'Ubah Password',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ChangeNotifierProvider.value(
                                            value: context
                                                .read<UserProfileViewModel>(),
                                            child: const EditPasswordScreen(),
                                          ),
                                    ),
                                  );
                                  /* Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ChangeNotifierProvider(
                                      create: (_) =>
                                          UserProfileViewModel()
                                            ..fetchUserProfile(),
                                      child: const EditPasswordScreen(),
                                    ),
                                  ),
                                ).then((_) {
                                  // Refresh profile when returning
                                  context
                                      .read<UserProfileViewModel>()
                                      .fetchUserProfile();
                                }); */
                                },
                              ),
                              _MenuItem(
                                icon: Icons.insert_drive_file_outlined,
                                iconBg: const Color(0xFFFAEEDA),
                                iconColor: const Color(0xFF854F0B),
                                label: 'Rapor Nilai',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ChangeNotifierProvider(
                                        create: (_) =>
                                            CourseViewModel()..fetchUserScore(),
                                        child: const RaporNilaiScreen(),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Logout card
                          _MenuCard(
                            items: [
                              _MenuItem(
                                icon: Icons.logout_rounded,
                                iconBg: const Color(0xFFFCEBEB),
                                iconColor: const Color(0xFFE24B4A),
                                label: 'Logout',
                                labelColor: const Color(0xFFE24B4A),
                                showChevron: false,
                                onTap: () => _logout(context),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Reusable menu card ───────────────────────────────────────────
class _MenuCard extends StatelessWidget {
  final List<_MenuItem> items;
  const _MenuCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 0.5),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final isLast = entry.key == items.length - 1;
          return Column(
            children: [
              entry.value,
              if (!isLast)
                const Divider(
                  height: 1,
                  indent: 16,
                  endIndent: 16,
                  color: Color(0xFFE0E0E0),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final Color? labelColor;
  final bool showChevron;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.onTap,
    this.labelColor,
    this.showChevron = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: labelColor ?? const Color(0xFF1A1A1A),
                ),
              ),
            ),
            if (showChevron)
              const Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: Colors.grey,
              ),
          ],
        ),
      ),
    );
  }
}
