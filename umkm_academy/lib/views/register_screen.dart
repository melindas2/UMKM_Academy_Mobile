import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/validators.dart';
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
  final TextEditingController nibController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController regencyController = TextEditingController();
  final TextEditingController districtController = TextEditingController();
  final TextEditingController villageController = TextEditingController();
  final TextEditingController namaUsahaController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController provinsiController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _isPasswordObscured = true;

  @override
  void dispose() {
    nibController.dispose();
    nameController.dispose();
    regencyController.dispose();
    districtController.dispose();
    villageController.dispose();
    namaUsahaController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    passwordController.dispose();
    provinsiController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister(RegisterViewModel viewModel) async {
    if (!_formKey.currentState!.validate()) return;

    final success = await viewModel.register(
      nib: nibController.text.trim(),
      name: nameController.text.trim(),
      namaUsaha: namaUsahaController.text.trim(),
      phoneNumber: phoneNumberController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
      provinsi: provinsiController.text.trim(),
      kotaKabupaten: regencyController.text.trim(),
      kecamatan: districtController.text.trim(),
      kelurahan: villageController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registrasi berhasil!')));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      final fieldMsg = viewModel.fieldErrors.entries
          .map((e) => '• ${e.value}')
          .join('\n');
      final fullMsg = [
        if (fieldMsg.isNotEmpty) fieldMsg,
        if (viewModel.errorMessage != null) viewModel.errorMessage!,
      ].join('\n');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(fullMsg), duration: const Duration(seconds: 4)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RegisterViewModel(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          title: const Text(
            "Registrasi",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          backgroundColor: AppColors.primary,
        ),
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    top: 10.0,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // NIB
                        AppTextField(
                          controller: nibController,
                          label: 'Nomor Induk Berusaha (NIB)',
                          hint: 'Masukkan NIB',
                          prefixIcon: Icons.badge,
                          keyboardType: TextInputType.number,
                          validator: Validators.validateNib,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                        const SizedBox(height: 16.0),

                        // Provinsi (static)
                        AppTextField(
                          controller: provinsiController,
                          label: 'Provinsi',
                          hint: 'Masukkan provinsi',
                          prefixIcon: Icons.location_on,
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? 'Masukkan provinsi'
                              : null,
                        ),
                        /* SizedBox(
                          width: double.infinity,
                          child: Text(
                            "Untuk sementara hanya untuk provinsi Banten",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),  */
                        const SizedBox(height: 16.0),

                        // Kota/Kabupaten
                        AppTextField(
                          controller: regencyController,
                          label: 'Kota/Kabupaten',
                          hint: 'Masukkan kota/kabupaten',
                          prefixIcon: Icons.location_city,
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? 'Masukkan kota/kabupaten'
                              : null,
                        ),
                        const SizedBox(height: 16.0),

                        // Kecamatan
                        AppTextField(
                          controller: districtController,
                          label: 'Kecamatan',
                          hint: 'Masukkan kecamatan',
                          prefixIcon: Icons.location_city,
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? 'Masukkan kecamatan'
                              : null,
                        ),
                        const SizedBox(height: 16.0),

                        // Kelurahan / Desa
                        AppTextField(
                          controller: villageController,
                          label: 'Kelurahan / Desa',
                          hint: 'Masukkan kelurahan/desa',
                          prefixIcon: Icons.home,
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? 'Masukkan kelurahan/desa'
                              : null,
                        ),
                        const SizedBox(height: 16.0),

                        // Nama Lengkap
                        AppTextField(
                          controller: nameController,
                          label: 'Nama Lengkap',
                          hint: 'Masukkan nama lengkap',
                          prefixIcon: Icons.person,
                          validator: (value) => Validators.validateRequired(
                            value,
                            'Nama Lengkap',
                          ),
                        ),
                        const SizedBox(height: 16.0),

                        // Nama Usaha
                        AppTextField(
                          controller: namaUsahaController,
                          label: 'Nama Usaha',
                          hint: 'Masukkan nama usaha',
                          prefixIcon: Icons.store,
                          validator: (value) =>
                              Validators.validateRequired(value, 'Nama Usaha'),
                        ),
                        const SizedBox(height: 16.0),

                        // Nomor HP
                        AppTextField(
                          controller: phoneNumberController,
                          label: 'Nomor Handphone',
                          hint: '08xxx...',
                          prefixIcon: Icons.phone,
                          keyboardType: TextInputType.phone,
                          validator: Validators.validatePhone,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\+?\d*'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),

                        // Email
                        AppTextField(
                          controller: emailController,
                          label: 'Email',
                          hint: 'Masukkan email',
                          prefixIcon: Icons.email,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.validateEmail,
                        ),
                        const SizedBox(height: 16.0),

                        // Password
                        AppTextField(
                          controller: passwordController,
                          label: 'Kata Sandi',
                          hint: 'Masukkan Kata Sandi',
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

                        // Register Button
                        Consumer<RegisterViewModel>(
                          builder: (context, viewModel, child) {
                            return SizedBox(
                              width: double.infinity,
                              child: SubmitButton(
                                color: AppColors.buttonColor,
                                onTap: () => _handleRegister(viewModel),
                                buttonText: viewModel.isLoading
                                    ? 'Loading...'
                                    : 'Registrasi',
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 32.0),

                        Row(
                          children: [
                            const Text("Sudah punya akun?"),
                            const SizedBox(width: 5),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginScreen(),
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
                        const SizedBox(height: 32.0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
