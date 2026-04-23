import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/login_validators.dart';
import 'package:umkm_academy/view_model/register_view_model.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/widgets/app_text_field.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nibController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController namaUsahaController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  Future<void> _handleRegister(RegisterViewModel viewModel) async {
    print('HANDLE REGISTER CALLED');
    if (!_formKey.currentState!.validate()) {
      print('Form validation failed');
      return;
    }
    print('CALLING API...');

    final success = await viewModel.register(
      nib: nibController.text,
      name: nameController.text,
      namaUsaha: namaUsahaController.text,
      phoneNumber: phoneNumberController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration successful')));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(viewModel.errorMessage ?? 'Error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool _isPasswordObscured = true;
    return ChangeNotifierProvider(
      create: (_) => RegisterViewModel(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          title: const Text("Registrasi"),
          backgroundColor: AppColors.primary,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // NIB Textfield
                  AppTextField(
                    controller: nibController,
                    label: 'Nomor Induk Berusaha (NIB)',
                    hint: 'Masukkan NIB',
                    prefixIcon: Icons.badge,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16.0),
                  // Name Textfield
                  AppTextField(
                    controller: nameController,
                    label: 'Nama Lengkap',
                    hint: 'Masukkan nama lengkap',
                    prefixIcon: Icons.person,
                  ),
                  const SizedBox(height: 16.0),
                  AppTextField(
                    controller: namaUsahaController,
                    label: 'Nama Usaha',
                    hint: 'Masukkan nama usaha',
                    prefixIcon: Icons.store,
                  ),
                  const SizedBox(height: 5.0),
                  Text(
                    "Nama Usaha tidak dapat diganti, pastikan sudah benar",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 12,
                    ),  
                  ),
                  const SizedBox(height: 10.0),
                  // phone number Textfield
                  AppTextField(
                    controller: phoneNumberController,
                    label: 'Nomor Telepon',
                    hint: 'Masukkan nomor telepon',
                    prefixIcon: Icons.phone,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\+?\d*')),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  // Email Textfield
                  AppTextField(
                    controller: emailController,
                    label: 'Email',
                    hint: 'Masukkan email',
                    prefixIcon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.validateEmail,
                  ),
                  // Password Textfield
                  const SizedBox(height: 16.0),
                  AppTextField(
                    controller: passwordController,
                    label: 'Password',
                    hint: 'Masukkan password',
                    prefixIcon: Icons.lock,
                    obscureText: _isPasswordObscured,
                    validator: Validators.validatePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordObscured = !_isPasswordObscured;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 32.0),
                  // register Button
                  Consumer<RegisterViewModel>(
                    builder: (context, viewModel, child) {
                      return SizedBox(
                        width: double.infinity,
                        child: SubmitButton(
                          color: AppColors.buttonColor,
                          onTap: () {
                            _handleRegister(viewModel);
                          },
                          buttonText: viewModel.isLoading
                              ? 'Loading...'
                              : 'Registrasi',
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32.0),
                  Row(
                    spacing: 5,
                    children: [
                      Text("Sudah punya akun?"),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Masuk di sini',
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
          ),
        ),
      ),
    );
  }
}
