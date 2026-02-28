import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/login_validators.dart';
import 'package:umkm_academy/view_model/register_view_model.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nibController = TextEditingController();
  TextEditingController nameController = TextEditingController();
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
    return ChangeNotifierProvider(
      create: (_) => RegisterViewModel(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // NIB Textfield
                  TextFormField(
                    controller: nibController,
                    //validator: Validators.validateEmail,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Nomor Induk Berusaha (NIB)',
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\+?\d*')),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  // Name Textfield
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Nama Lengkap',
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  // phone number Textfield
                  TextFormField(
                    controller: phoneNumberController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Nomor Telepon',
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\+?\d*')),
                    ],
                  ),
                  const SizedBox(height: 16.0),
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
                  // register Button
                  Consumer<RegisterViewModel>(
                    builder: (context, viewModel, child) {
                      return SizedBox(
                        width: double.infinity,
                        child: SubmitButton(
                          onTap: () {
                            _handleRegister(viewModel);
                          },
                          buttonText: viewModel.isLoading ? 'Loading...' : 'Registrasi',
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32.0),
                  Row(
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
      ),
    );
  }
}
