import 'package:flutter/material.dart';
import 'package:umkm_academy/services/api.dart';
import 'package:umkm_academy/utils/login_validators.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  
  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await Api.login(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login berhasil')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: 
        SafeArea(child: Padding(padding:  EdgeInsets.all(16.0), 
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
                    _submit();
                  },
                  buttonText: 'Masuk',
                )
              ),
              const SizedBox(height: 32.0),
              Row(children: [
                Text("Belum punya akun?"),
                GestureDetector(
                  onTap: () {
                    /* Navigator.pushReplacement(
                      context, 
                      MaterialPageRoute(builder:(context) => const LoginScreen())
                    ); */
                  },
                  child: const Text('Registrasi di sini',
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                )
              ],)
            ],
            )
            
          )
        )
      ),
    );
  }
}