import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:umkm_academy/app.dart';
import 'package:umkm_academy/utils/login_validators.dart';
import 'package:umkm_academy/view_model/login_view_model.dart';
import 'package:umkm_academy/views/register_screen.dart';
import 'package:umkm_academy/widgets/submit_button.dart';
import 'package:umkm_academy/utils/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final LoginViewModel viewModel = LoginViewModel();

  bool _isPasswordObscured = true;

  Future<void> _submit(LoginViewModel viewModel) async {
    if (!_formKey.currentState!.validate()) return;

    final success = await viewModel.login(
      email: emailController.text,
      password: passwordController.text,
    );

    if (!mounted) return; // ← moved here, before everything else

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AuthWrapper()),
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
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 100.0),
              SvgPicture.asset('assets/umkm_academy_logo.svg', width: 236),
              const SizedBox(height: 100.0),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Email Textfield
                    TextFormField(
                      controller: emailController,
                      validator: Validators.validateEmail,
                      decoration: InputDecoration(
                        /* border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10.0),),
                        ), */
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10.0),),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                        fillColor: AppColors.background,
                        labelText: 'Email',
                      ),
                    ),
                    // Password Textfield
                    const SizedBox(height: 16.0),
                    TextFormField(
                      controller: passwordController,
                      validator: Validators.validatePassword,
                      obscureText: _isPasswordObscured,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10.0),),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                        labelText: 'Password',
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordObscured
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            // Update state to refresh UI
                            setState(() {
                              _isPasswordObscured = !_isPasswordObscured;
                            });
                          },
                        ),
                      ),
                    ),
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
                    Row(
                      spacing: 5,
                      children: [
                        Text("Belum punya akun?"),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'Registrasi di sini',
                            style: TextStyle(
                              color: AppColors.buttonColor,
                              decoration: TextDecoration.underline,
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
        ),
      ),
    );
  }
}
