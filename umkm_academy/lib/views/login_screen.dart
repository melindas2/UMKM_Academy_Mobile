import 'package:flutter/material.dart';
import 'package:umkm_academy/app.dart';
import 'package:umkm_academy/utils/login_validators.dart';
import 'package:umkm_academy/view_model/login_view_model.dart';
import 'package:umkm_academy/views/register_screen.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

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
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Email Textfield
                TextFormField(
                  controller: emailController,
                  validator: Validators.validateEmail,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Email',
                  ),
                ),
                // Password Textfield
                const SizedBox(height: 16.0),
                TextFormField(
                  controller: passwordController,
                  validator: Validators.validatePassword,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Password',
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
                  ),
                ),
                const SizedBox(height: 32.0),
                Row(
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
                          color: Colors.blue,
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
    );
  }
}
