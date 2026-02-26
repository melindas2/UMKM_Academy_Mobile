import 'package:flutter/material.dart';
import 'package:umkm_academy/services/api.dart';
import 'package:umkm_academy/utils/login_validators.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nibController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  
  void _register() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await Api.register(
        //nib: nibController.text,
        name: nameController.text,
        //username: userNameController.text,
        email: emailController.text,
        password: passwordController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration successful')),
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
              // NIB Textfield
              TextFormField(
                controller: nibController,
                validator: Validators.validateEmail,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Nomor Induk Berusaha (NIB)',
                ),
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
              // Name Textfield
              TextFormField(
                controller: userNameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username',
                ),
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
              SizedBox(
                width: double.infinity,
                child: SubmitButton(
                  onTap: () {
                    _register();
                  },
                  buttonText: 'Registrasi',
                )
              ),
              const SizedBox(height: 32.0),
              Row(children: [
                Text("Sudah punya akun?"),
                GestureDetector(
                  onTap: () {
                    /* Navigator.pushReplacement(
                      context, 
                      MaterialPageRoute(builder:(context) => const LoginScreen())
                    ); */
                  },
                  child: const Text('Masuk di sini',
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