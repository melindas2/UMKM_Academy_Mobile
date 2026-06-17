import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/validators.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/views/forgot_password_screen.dart';
import 'package:umkm_academy/widgets/app_text_field.dart';

class EditPasswordScreen extends StatefulWidget {
  const EditPasswordScreen({super.key});

  @override
  State<EditPasswordScreen> createState() => _EditPasswordScreenState();
}

class _EditPasswordScreenState extends State<EditPasswordScreen> {
  final _enterCurrentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  /* String _enterCurrentPassword = '';
  String _newPassword = '';
  String _confirmPassword = ''; */

  bool _isPasswordObscured = true;
  bool _isNewPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      if (!mounted) return;
      final vm = context.read<UserProfileViewModel>();
      if (vm.user == null) await vm.fetchUserProfile();

      final user = vm.user;
      if (user != null) {
        setState(() {
          /* _enterCurrentPassword = '';
          _newPassword = '';
          _confirmPassword = ''; */
        });
      }
    });
  }

  /* String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return '?';
  } */

  @override
  void dispose() {
    _enterCurrentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text(
          "Ubah Kata Sandi",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: Consumer<UserProfileViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator(
              color: AppColors.buttonColor,
              backgroundColor: AppColors.primary,
            ));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  AppTextField(
                    controller: _enterCurrentPasswordController,
                    label: 'Kata Sandi Saat Ini',
                    hint: 'Masukkan kata sandi saat ini',
                    prefixIcon: Icons.lock_outline_rounded,
                    obscureText: _isPasswordObscured,
                    validator: Validators.validatePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                        size: 18,
                        color: Colors.grey,
                      ),
                      onPressed: () => setState(
                        () => _isPasswordObscured = !_isPasswordObscured,
                      ),
                    ),
                  ),

                  Row(
                    spacing: 5,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ForgotPasswordScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Lupa Password?',
                          style: TextStyle(
                            color: AppColors.buttonColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _newPasswordController,
                    label: 'Kata Sandi Baru',
                    hint: 'Masukkan kata sandi baru',
                    prefixIcon: Icons.lock_outline_rounded,
                    obscureText: _isNewPasswordObscured,
                    keyboardType: TextInputType.name,
                    validator: Validators.validatePassword,
                    /* (val) {
                      if (val == null || val.isEmpty) {
                        return 'Kata sandi baru tidak boleh kosong';
                      }
                      if (val.length < 6) {
                        return 'Kata sandi harus minimal 8 karakter';
                      }
                      return null;
                    }, */
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isNewPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                        size: 18,
                        color: Colors.grey,
                      ),
                      onPressed: () => setState(
                        () => _isNewPasswordObscured = !_isNewPasswordObscured,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _confirmPasswordController,
                    label: 'Konfirmasi Kata Sandi',
                    hint: 'Konfirmasi kata sandi baru',
                    prefixIcon: Icons.lock_outline_rounded,
                    obscureText: _isConfirmPasswordObscured,
                    keyboardType: TextInputType.name,
                    validator: Validators.validatePassword,
                    /* (val) {
                      if (val == null || val.isEmpty) {
                        return 'Konfirmasi kata sandi tidak boleh kosong';
                      }
                      if (val != _newPasswordController.text) {
                        return 'Kata sandi tidak cocok';
                      }
                      return null;
                    }, */
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                        size: 18,
                        color: Colors.grey,
                      ),
                      onPressed: () => setState(
                        () => _isConfirmPasswordObscured =
                            !_isConfirmPasswordObscured,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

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

    final messenger = ScaffoldMessenger.of(context);

    final success = await vm.updatePassword(
      currentPassword: _enterCurrentPasswordController.text,
      newPassword: _newPasswordController.text,
    );

    if (!mounted) return;

    if (success) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Kata sandi berhasil diperbarui')),
      );

      Navigator.pop(context);
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(vm.error ?? 'Gagal update kata sandi')),
      );
    }
  }
}
