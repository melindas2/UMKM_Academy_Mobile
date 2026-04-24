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
  final String? kecamatan;
  final String? desa;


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
    this.kecamatan,
    this.desa,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      nib: json["nib"] ?? "",
      name: json["name"] ?? "User",
      namaUsaha: json["nama_usaha"] ?? "",
      kecamatan: json["kecamatan"] ?? "",
      desa: json["desa"] ?? "",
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