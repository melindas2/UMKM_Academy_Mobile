import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/widgets/app_text_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _nibController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _currentName = '';
  String _currentEmail = '';
  String _currentPhone = '';
  String _currentNib = '';
  String? _currentProfilePicture;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final vm = context.read<UserProfileViewModel>();
      if (vm.user == null) await vm.fetchUserProfile();

      final user = vm.user;
      if (user != null && mounted) {
        setState(() {
          _currentName = user.name;
          _currentEmail = user.email;
          _currentPhone = user.phoneNumber;
          _currentNib = user.nib;
          _currentProfilePicture = user.profilePicture;
        });
        _nameController.text = user.name;
        _emailController.text = user.email;
        _phoneController.text = user.phoneNumber;
        _nibController.text = user.nib;
        _currentProfilePicture = user.profilePicture;
      }
    });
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

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _nibController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text("Edit Profil", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),),
        
        backgroundColor: AppColors.primary,
      ),
      body: Consumer<UserProfileViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.error != null) {
            return Center(child: Text(vm.error!));
          }

          final user = vm.user;

          // Build initials for avatar
          final initials = user != null && user.name.isNotEmpty
              ? user.name
                    .trim()
                    .split(' ')
                    .map((e) => e[0])
                    .take(2)
                    .join()
                    .toUpperCase()
              : '?';

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Avatar section
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 47,
                        backgroundColor: AppColors.secondary,
                        backgroundImage:
                            (_currentProfilePicture != null &&
                                _currentProfilePicture!.isNotEmpty)
                            ? NetworkImage(_currentProfilePicture!)
                            : null,
                        child:
                            (_currentProfilePicture == null ||
                                _currentProfilePicture!.isEmpty)
                            ? Text(
                                _getInitials(_currentName),
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF185FA5),
                                ),
                              )
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            // TODO: pick image
                          },
                          child: Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: const Color(0xFF185FA5),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFF5F5F5),
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.edit_rounded,
                              size: 13,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ubah foto profil',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF185FA5),
                    ),
                  ),

                  const SizedBox(height: 28),

                  AppTextField(
                    controller: _nameController,
                    label: 'Nama lengkap',
                    hint: _currentName.isNotEmpty
                        ? _currentName
                        : 'Masukkan nama Anda',
                    prefixIcon: Icons.person_outline_rounded,
                    keyboardType: TextInputType.name,
                    validator: (val) => (val == null || val.isEmpty)
                        ? 'Nama tidak boleh kosong'
                        : null,
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _emailController,
                    label: 'Email',
                    hint: _currentEmail.isNotEmpty
                        ? _currentEmail
                        : 'Masukkan email Anda',
                    prefixIcon: Icons.mail_outline_rounded,
                    keyboardType: TextInputType.emailAddress,
                    validator: (val) {
                      if (val == null || val.isEmpty)
                        return 'Email tidak boleh kosong';
                      if (!val.contains('@')) return 'Format email tidak valid';
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _phoneController,
                    label: 'Nomor telepon',
                    hint: _currentPhone.isNotEmpty
                        ? _currentPhone
                        : 'Masukkan nomor telepon',
                    prefixIcon: Icons.phone_outlined,
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _nibController,
                    label: 'Nomor Induk Berusaha (NIB)',
                    hint: _currentNib.isNotEmpty
                        ? _currentNib
                        : 'Masukkan NIB Anda',
                    prefixIcon: Icons.badge_outlined,
                    keyboardType: TextInputType.number,
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Divider(height: 1, color: Color(0xFFE0E0E0)),
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleSave,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Simpan perubahan',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Batal',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    final vm = context.read<UserProfileViewModel>();

    final success = await vm.updateProfile(
      name: _nameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      nib: _nibController.text,
      // you can add photo later
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil berhasil diperbarui')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(vm.error ?? 'Gagal update profil')),
      );
    }
  }
}
