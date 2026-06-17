class UserProfileModel {
  final String nib;
  final String name;
  final String? namaUsaha;
  final String email;
  final String phoneNumber;
  final int? level;
  final String? profilePicture;
  final int? totalPassed;
  final int? income;
  final String? provinsi;
  final String? kotaKabupaten;
  final String? kecamatan;
  final String? kelurahan;
  String? kotaKabupatenId;
  String? kecamatanId;
  String? kelurahanId;

  UserProfileModel({
    required this.nib,
    required this.name,
    this.namaUsaha,
    required this.email,
    required this.phoneNumber,
    this.level,
    this.profilePicture,
    this.totalPassed,
    this.income,
    this.provinsi,
    this.kotaKabupatenId,
    this.kotaKabupaten,
    this.kecamatanId,
    this.kelurahanId,
    this.kecamatan,
    this.kelurahan,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      nib: json["nib"] ?? "",
      name: json["name"] ?? "User",
      namaUsaha: json["nama_usaha"] ?? "",
      provinsi: json["provinsi"] ?? "",
      kotaKabupatenId: json["kota_kabupaten_id"]?.toString(),
      kotaKabupaten: json["kota_kabupaten"] ?? "",
      kecamatanId: json["kecamatan_id"]?.toString(),
      kelurahanId: json["kelurahan_id"]?.toString(),
      kecamatan: json["kecamatan"] ?? "",
      kelurahan: json["kelurahan"] ?? "",
      email: json["email"] ?? "",
      phoneNumber: json["phone"] ?? "",
      level: json["level"] ?? 1,
      profilePicture: json["photo_url"] ?? "",
      totalPassed: json["totalPassed"] is int
          ? json["totalPassed"]
          : int.tryParse(json["totalPassed"].toString()) ?? 0,
      income: json["income"] is int
          ? json["income"]
          : int.tryParse(json["income"].toString()) ?? 0,
    );
  }
}

class IncomeModel {
  final String id;
  final int income;
  final String createdAt;

  IncomeModel({
    required this.id,
    required this.income,
    required this.createdAt,
  });

  factory IncomeModel.fromJson(Map<String, dynamic> json) {
    return IncomeModel(
      id: json['id'] ?? '',
      income: json['income'] ?? 0,
      createdAt: json['created_at'] ?? '',
    );
  }
}
