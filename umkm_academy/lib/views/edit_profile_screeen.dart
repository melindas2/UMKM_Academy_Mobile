import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/model/wilayah_model.dart';
import 'package:umkm_academy/services/wilayah_service.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/user_profile_view_model.dart';
import 'package:umkm_academy/widgets/app_text_field.dart';
import 'package:umkm_academy/widgets/searchable_dropdown.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _usahaNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _nibController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _districtController = TextEditingController();
  final _villageController = TextEditingController();
  final _regencyController = TextEditingController();
  List<Regency> regencies = [];
  List<Regency> districts = [];
  List<Regency> filteredDistricts = [];
  List<Regency> villages = [];
  List<Regency> filteredVillages = [];
  bool _kotaTouched = false;

  Regency? selectedRegency;
  Regency? selectedDistrict;
  Regency? selectedVillage;
  String _currentName = '';
  String _currentEmail = '';
  String _currentPhone = '';
  String _currentNib = '';
  String? _currentProfilePicture;

  File? _selectedImage;

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      if (!mounted) return;
      final vm = context.read<UserProfileViewModel>();

      if (vm.user == null) {
        await vm.fetchUserProfile();
      }
      final r = await WilayahService.loadRegencies();
      final d = await WilayahService.loadDistricts();
      final v = await WilayahService.loadVillages();

      if (!mounted) return;

      final user = vm.user;

      setState(() {
        regencies = r;
        districts = d;
        villages = v;

        if (user != null) {
          _nameController.text = user.name;
          _usahaNameController.text = user.namaUsaha ?? '';
          _emailController.text = user.email;
          _phoneController.text = user.phoneNumber;
          _nibController.text = user.nib;
          _currentName = user.name;
          _currentEmail = user.email;
          _currentPhone = user.phoneNumber;
          _currentNib = user.nib;
          _currentProfilePicture = user.profilePicture;

          final regencyId = int.tryParse(user.kotaKabupatenId ?? '');
          final districtId = int.tryParse(user.kecamatanId ?? '');
          final villageId = int.tryParse(user.kelurahanId ?? '');

          debugPrint('kotaKabupatenId from user: ${user.kotaKabupatenId}');
          debugPrint('regencyId parsed: $regencyId');
          debugPrint('all regency IDs: ${r.map((x) => x.id).take(5).toList()}');

          // 1. Find regency first
          selectedRegency = regencies.firstWhere(
            (r) => r.id == regencyId,
            orElse: () => Regency(id: -1, name: '', parentId: -1),
          );
          if (selectedRegency!.id == -1) {
            selectedRegency = null;
          } else {
            _regencyController.text = selectedRegency!.name;
            filteredDistricts = districts
                .where((d) => d.parentId == selectedRegency!.id)
                .toList();
          }

          // 2. Then find district
          selectedDistrict = filteredDistricts.firstWhere(
            (d) => d.id == districtId,
            orElse: () => Regency(id: -1, name: '', parentId: -1),
          );
          if (selectedDistrict!.id == -1) {
            selectedDistrict = null;
          } else {
            _districtController.text = selectedDistrict!.name;
            filteredVillages = villages
                .where((v) => v.parentId == selectedDistrict!.id)
                .toList();
          }

          // 3. Then find village
          selectedVillage = filteredVillages.firstWhere(
            (v) => v.id == villageId,
            orElse: () => Regency(id: -1, name: '', parentId: -1),
          );
          if (selectedVillage!.id == -1) {
            selectedVillage = null;
          } else {
            _villageController.text = selectedVillage!.name;
          }
        }
      });
    });
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery, // or ImageSource.camera
      imageQuality: 80,
    );

    if (pickedFile == null) return;

    setState(() {
      _selectedImage = File(pickedFile.path);
    });
  }

  Future<void> loadRegionData() async {
    final r = await WilayahService.loadRegencies();
    final d = await WilayahService.loadDistricts();
    final v = await WilayahService.loadVillages();

    if (!mounted) return;

    setState(() {
      regencies = r;
      districts = d;
      villages = v;
    });
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return '?';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _nibController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text(
          "Edit Profil",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),

        backgroundColor: AppColors.primary,
      ),
      body: Consumer<UserProfileViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.error != null) {
            return Center(child: Text(vm.error!));
          }
          /* 
          final user = vm.user;

          // Build initials for avatar
          final initials = user != null && user.name.isNotEmpty
              ? user.name
                    .trim()
                    .split(' ')
                    .map((e) => e[0])
                    .take(2)
                    .join()
                    .toUpperCase()
              : '?'; */

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Avatar section
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 47,
                        backgroundColor: AppColors.secondary,
                        backgroundImage: _selectedImage != null
                            ? FileImage(_selectedImage!)
                            : (_currentProfilePicture != null &&
                                  _currentProfilePicture!.isNotEmpty)
                            ? NetworkImage(_currentProfilePicture!)
                            : null,
                        child:
                            (_selectedImage == null &&
                                (_currentProfilePicture == null ||
                                    _currentProfilePicture!.isEmpty))
                            ? Text(
                                _getInitials(_currentName),
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF185FA5),
                                ),
                              )
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: const Color(0xFF185FA5),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFF5F5F5),
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.edit_rounded,
                              size: 13,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ubah foto profil',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF185FA5),
                    ),
                  ),

                  const SizedBox(height: 28),

                  SearchableDropdownField(
                    label: "Kota/Kabupaten",
                    hint: "Pilih kota/kabupaten",
                    prefixIcon: Icons.location_city,
                    data: regencies,
                    controller: _regencyController,
                    validator: (val) {
                      if (_kotaTouched && selectedRegency == null) {
                        return 'Pilih kota/kabupaten';
                      }
                      return null;
                    },
                    onSelected: (regency) {
                      setState(() {
                        _kotaTouched = true;
                        selectedRegency = regency;
                        selectedDistrict = null;
                        selectedVillage = null;
                        _districtController.clear();
                        _villageController.clear();
                        filteredDistricts = regency == null
                            ? []
                            : districts
                                  .where((d) => d.parentId == regency.id)
                                  .toList();
                        filteredVillages = [];
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  SearchableDropdownField(
                    label: "Kecamatan",
                    hint: "Pilih kecamatan",
                    prefixIcon: Icons.location_city,
                    data: filteredDistricts, // ← was "districts"
                    controller: _districtController,
                    enabled: _kotaTouched && selectedRegency != null,
                    validator: (val) {
                      if (_kotaTouched && selectedDistrict == null) {
                        return 'Pilih kecamatan';
                      }
                      return null;
                    },
                    onSelected: (region) {
                      setState(() {
                        selectedDistrict = region;
                        selectedVillage = null;
                        _villageController.clear();
                        filteredVillages = region == null
                            ? []
                            : villages
                                  .where((v) => v.parentId == region.id)
                                  .toList();
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  SearchableDropdownField(
                    label: "Kelurahan / Desa",
                    hint: "Pilih kelurahan",
                    prefixIcon: Icons.home,
                    data: filteredVillages,
                    controller: _villageController,
                    enabled: _kotaTouched && selectedDistrict != null,
                    validator: (val) {
                      if (_kotaTouched && selectedVillage == null) {
                        return 'Pilih kelurahan';
                      }
                      return null;
                    },
                    onSelected: (region) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (!mounted) return;

                        setState(() {
                          selectedVillage = region;
                        });
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _nameController,
                    label: 'Nama lengkap',
                    hint: _currentName.isNotEmpty
                        ? _currentName
                        : 'Masukkan nama Anda',
                    prefixIcon: Icons.person_outline_rounded,
                    keyboardType: TextInputType.name,
                    validator: (val) => (val == null || val.isEmpty)
                        ? 'Nama tidak boleh kosong'
                        : null,
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _usahaNameController,
                    label: 'Nama Usaha',
                    hint: _currentName.isNotEmpty
                        ? _currentName
                        : 'Masukkan nama Anda',
                    prefixIcon: Icons.person_outline_rounded,
                    keyboardType: TextInputType.name,
                    validator: (val) => (val == null || val.isEmpty)
                        ? 'Nama tidak boleh kosong'
                        : null,
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _emailController,
                    label: 'Email',
                    hint: _currentEmail.isNotEmpty
                        ? _currentEmail
                        : 'Masukkan email Anda',
                    prefixIcon: Icons.mail_outline_rounded,
                    keyboardType: TextInputType.emailAddress,
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return 'Email tidak boleh kosong';
                      }
                      if (!val.contains('@')) return 'Format email tidak valid';
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _phoneController,
                    label: 'Nomor telepon',
                    hint: _currentPhone.isNotEmpty
                        ? _currentPhone
                        : 'Masukkan nomor telepon',
                    prefixIcon: Icons.phone_outlined,
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 16),

                  AppTextField(
                    controller: _nibController,
                    label: 'Nomor Induk Berusaha (NIB)',
                    hint: _currentNib.isNotEmpty
                        ? _currentNib
                        : 'Masukkan NIB Anda',
                    prefixIcon: Icons.badge_outlined,
                    keyboardType: TextInputType.number,
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Divider(height: 1, color: Color(0xFFE0E0E0)),
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleSave,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Simpan perubahan',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Batal',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    final vm = context.read<UserProfileViewModel>();

    final success = await vm.updateProfile(
      kotaKabupatenId: selectedRegency?.id.toString(),
      kotaKabupaten: selectedRegency?.name,
      kecamatanId: selectedDistrict?.id.toString(),
      kecamatan: selectedDistrict?.name,
      kelurahanId: selectedVillage?.id.toString(),
      kelurahan: selectedVillage?.name,
      name: _nameController.text,
      nameUsaha: _usahaNameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      nib: _nibController.text,
      photoFile: _selectedImage,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil berhasil diperbarui')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(vm.error ?? 'Gagal update profil')),
      );
    }
  }
}
