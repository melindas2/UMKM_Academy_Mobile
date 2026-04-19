class UserProfileModel {
  final String nib;
  final String name;
  final String email;
  final String phoneNumber;
  final int? level;
  final String? profilePicture;
  final int? totalPassed;

  UserProfileModel({
    required this.nib,
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.level,
    this.profilePicture,
    this.totalPassed
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      nib: json["nib"] ?? "",
      name: json["name"] ?? "User",
      email: json["email"] ?? "",
      phoneNumber: json["phone"] ?? "",
      level: json["level"] ?? 1,
      profilePicture: json["photo_url"] ?? "",
      totalPassed: json["totalPassed"] is int 
        ? json["totalPassed"] 
        : int.tryParse(json["totalPassed"].toString()) ?? 0,
    );
  }
}
