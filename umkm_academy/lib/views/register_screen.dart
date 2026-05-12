import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/model/wilayah_model.dart';
import 'package:umkm_academy/services/wilayah_service.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/validators.dart';
import 'package:umkm_academy/view_model/register_view_model.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/widgets/app_text_field.dart';
import 'package:umkm_academy/widgets/searchable_dropdown.dart';
import 'package:umkm_academy/widgets/submit_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nibController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController regencyController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController villageController = TextEditingController();
  TextEditingController namaUsahaController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  List<Regency> regencies = [];
  List<Regency> districts = [];
  List<Regency> filteredDistricts = [];
  List<Regency> villages = [];
  List<Regency> filteredVillages = [];

  int? selectedRegencyId;
  String? selectedRegencyName;
  int? selectedDistrictId;
  String? selectedDistrictName;
  int? selectedVillageId;
  String? selectedVillageName;

  final provinsiList = [Regency(id: 36, name: 'Banten', parentId: 0)];

  final _formKey = GlobalKey<FormState>();

  Future<void> _handleRegister(RegisterViewModel viewModel) async {
    if (!_formKey.currentState!.validate()) return;

    final success = await viewModel.register(
      nib: nibController.text,
      name: nameController.text,
      namaUsaha: namaUsahaController.text,
      phoneNumber: phoneNumberController.text,
      email: emailController.text,
      password: passwordController.text,
      kotaKabupatenId: selectedRegencyId?.toString() ?? '',
      kotaKabupaten: selectedRegencyName ?? '',
      kecamatanId: selectedDistrictId?.toString() ?? '',
      kecamatan: selectedDistrictName ?? '',
      kelurahanId: selectedVillageId?.toString() ?? '',
      kelurahan: selectedVillageName ?? '',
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
      // Build a readable message from field errors + general error
      final vm = viewModel;
      final fieldMsg = vm.fieldErrors.entries
          .map((e) => '• ${e.value}')
          .join('\n');
      final fullMsg = [
        if (fieldMsg.isNotEmpty) fieldMsg,
        if (vm.errorMessage != null) vm.errorMessage!,
      ].join('\n');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(fullMsg), duration: const Duration(seconds: 4)),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    loadRegionData();
  }

  Future<void> loadRegionData() async {
    final r = await WilayahService.loadRegencies();
    final d = await WilayahService.loadDistricts();
    final v = await WilayahService.loadVillages();

    //debugPrint('regencies count: ${r.length}'); // ADD THIS

    setState(() {
      regencies = r;
      districts = d;
      villages = v;
    });
  }

  bool _isPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    /* void onDistrictChanged(int? districtId) {
      setState(() {
        selectedDistrictId = districtId;
        selectedVillageId = null;

        filteredVillages = villages
            .where((v) => v.parentId == districtId)
            .toList();
      });
    } */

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
                        // NIB Textfield
                        AppTextField(
                          controller: nibController,
                          label: 'Nomor Induk Berusaha (NIB)',
                          hint: 'Masukkan NIB',
                          prefixIcon: Icons.badge,
                          keyboardType: TextInputType.number,
                          validator: Validators.validateNib,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\+?\d*'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                        SearchableDropdownField(
                          label: "Provinsi",
                          hint: "Provinsi",
                          prefixIcon: Icons.location_on,
                          data: provinsiList,
                          controller: TextEditingController(text: 'Banten'),
                          enabled: false,
                          onSelected: (_) {},
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            "Untuk sementara hanya untuk provinsi Banten",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        SearchableDropdownField(
                          label: "Kota/Kabupaten",
                          hint: "Pilih kota/kabupaten",
                          prefixIcon: Icons.location_city,
                          data: regencies,
                          controller: regencyController,
                          validator: (value) => selectedRegencyId == null
                              ? 'Pilih kota/kabupaten'
                              : null,
                          onSelected: (regency) {
                            setState(() {
                              if (regency == null) {
                                selectedRegencyId = null;
                                selectedRegencyName = null;
                                filteredVillages = [];
                                return;
                              }

                              selectedRegencyId = regency.id;
                              selectedRegencyName = regency.name;

                              // reset kecamatan
                              selectedDistrictId = null;
                              selectedDistrictName = null;
                              districtController.clear();

                              if (selectedRegencyName == 'LUAR BANTEN') {
                                filteredDistricts = [
                                  Regency(
                                    id: 999002,
                                    name: 'LUAR BANTEN',
                                    parentId: 999001,
                                  ),
                                ];

                                selectedDistrictId = 999002;
                                selectedDistrictName = 'LUAR BANTEN';
                                districtController.text = 'LUAR BANTEN';

                                filteredVillages = [
                                  Regency(
                                    id: 999003,
                                    name: 'LUAR BANTEN',
                                    parentId: 999002,
                                  ),
                                ];

                                selectedVillageId = 999003;
                                selectedVillageName = 'LUAR BANTEN';
                                villageController.text = 'LUAR BANTEN';

                                return;
                              }

                              filteredDistricts = districts
                                  .where((v) => v.parentId == selectedRegencyId)
                                  .toList();
                            });
                          },
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            "Peserta di luar Banten dapat memilih opsi 'Luar Banten' pada Kota/Kabupaten",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        SearchableDropdownField(
                          label: "Kecamatan",
                          hint: "Pilih kecamatan",
                          prefixIcon: Icons.location_city,
                          data: filteredDistricts,
                          controller: districtController,
                          enabled: selectedRegencyId != null,
                          validator: (value) => selectedDistrictId == null
                              ? 'Pilih kecamatan'
                              : null,
                          onSelected: (region) {
                            setState(() {
                              if (region == null) {
                                selectedDistrictId = null;
                                selectedDistrictName = null;
                                filteredVillages = [];
                                return;
                              }

                              selectedDistrictId = region.id;
                              selectedDistrictName = region.name;

                              // reset kelurahan
                              selectedVillageId = null;
                              selectedVillageName = null;
                              villageController.clear();

                              filteredVillages = villages
                                  .where(
                                    (v) => v.parentId == selectedDistrictId,
                                  )
                                  .toList();
                            });
                          },
                        ),
                        const SizedBox(height: 16.0),
                        SearchableDropdownField(
                          label: "Kelurahan / Desa",
                          hint: "Pilih kelurahan",
                          prefixIcon: Icons.home,
                          data: filteredVillages,
                          controller: villageController,
                          enabled: selectedDistrictId != null,
                          validator: (value) => selectedVillageName == null
                              ? 'Pilih kelurahan'
                              : null,
                          onSelected: (region) {
                            setState(() {
                              selectedVillageId = region?.id;
                              selectedVillageName = region?.name;
                            });
                          },
                        ),
                        const SizedBox(height: 16.0),
                        // Name Textfield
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
                        AppTextField(
                          controller: namaUsahaController,
                          label: 'Nama Usaha',
                          hint: 'Masukkan nama usaha',
                          validator: (value) =>
                              Validators.validateRequired(value, 'Nama Usaha'),
                          prefixIcon: Icons.store,
                        ),
                        /* const SizedBox(height: 5.0),
                        Text(
                          "Nama Usaha tidak dapat diganti, pastikan sudah benar",
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ), */
                        const SizedBox(height: 10.0),
                        // phone number Textfield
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
          ),
        ),
      ),
    );
  }
}
