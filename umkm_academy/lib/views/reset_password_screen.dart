import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:umkm_academy/utils/validators.dart';
import 'package:umkm_academy/view_model/forgot_password_view_model.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/widgets/app_text_field.dart';
import 'package:umkm_academy/widgets/submit_button.dart';
import 'package:umkm_academy/utils/app_colors.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String otp;

  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.otp,
  });

  @override
  State<ResetPasswordScreen> createState() => ResetPasswordScreenState();
}

class ResetPasswordScreenState extends State<ResetPasswordScreen> {
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final ForgotPasswordViewModel viewModel = ForgotPasswordViewModel();

  bool _isPasswordObscured = true;

  Future<void> _submit(ForgotPasswordViewModel viewModel) async {
    if (!_formKey.currentState!.validate()) return;

    final success = await viewModel.resetPassword(
      email: widget.email,
      otp: widget.otp,
      newPassword: passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password berhasil direset. Silakan login dengan password baru Anda.')),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(viewModel.errorMessage ?? 'Error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text("Reset Password", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.primary,
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 100.0),
                    SvgPicture.asset(
                      'assets/umkm_academy_logo.svg',
                      width: 236,
                    ),
                    const SizedBox(height: 50.0),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const Text(
                            'Masukkan password baru Anda untuk mengatur ulang password',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.textMain,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          // Password Textfield
                          AppTextField(
                            controller: passwordController,
                            label: 'Password',
                            hint: 'Masukkan password Anda',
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
                                () =>
                                    _isPasswordObscured = !_isPasswordObscured,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          const SizedBox(height: 32.0),
                          // Tombol Registrasi
                          SizedBox(
                            width: double.infinity,
                            child: SubmitButton(
                              onTap: () {
                                _submit(viewModel);
                              },
                              buttonText: 'Masuk',
                              color: AppColors.buttonColor,
                            ),
                          ),
                          const SizedBox(height: 32.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
