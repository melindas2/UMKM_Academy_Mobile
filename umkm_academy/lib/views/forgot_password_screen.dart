import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:umkm_academy/utils/validators.dart';
import 'package:umkm_academy/view_model/forgot_password_view_model.dart';
import 'package:umkm_academy/views/verify_otp_screen.dart';
import 'package:umkm_academy/widgets/app_text_field.dart';
import 'package:umkm_academy/widgets/submit_button.dart';
import 'package:umkm_academy/utils/app_colors.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => ForgotPasswordScreenState();
}

class ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  TextEditingController emailController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final ForgotPasswordViewModel viewModel = ForgotPasswordViewModel();

  Future<void> _submit(ForgotPasswordViewModel viewModel) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {});

    final success = await viewModel.forgotPassword(email: emailController.text);
    setState(() {});
    if (!mounted) return;

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VerifyOtpScreen(email: emailController.text),
        ),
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
        title: const Text(
          "Lupa Password",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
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
                                'Masukkan email anda yang terdaftar untuk menerima reset password',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.textMain,
                                ),
                              ),
                              const SizedBox(height: 10.0),
                              // Email Textfield
                              AppTextField(
                                controller: emailController,
                                label: 'Email',
                                hint: 'Masukkan email Anda yang terdaftar',
                                prefixIcon: Icons.mail_outline_rounded,
                                keyboardType: TextInputType.emailAddress,
                                validator: Validators.validateEmail,
                              ),
                              const SizedBox(height: 16),

                              const SizedBox(height: 32.0),
                              // Tombol Registrasi
                              SizedBox(
                                width: double.infinity,
                                child: SubmitButton(
                                  onTap: viewModel.isLoading
                                      ? null
                                      : () => _submit(viewModel),
                                  buttonText: viewModel.isLoading
                                      ? 'Mengirim...'
                                      : 'Kirim Kode',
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
            if (viewModel.isLoading)
              Container(
                color: Colors.black.withValues(alpha: 0.4), // semi-transparent
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.buttonColor,
                    backgroundColor: AppColors.primary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
