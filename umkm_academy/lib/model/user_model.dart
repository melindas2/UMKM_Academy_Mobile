class User {
  final String id;
  final String name;
  final String email;

  const User({
    required this.id,
    required this.name,
    required this.email,
  });
}

class UserModel {
  final String nib;
  final String name;
  final String email;
  final String phoneNumber;
  final String password;

  UserModel({
    required this.nib,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "nib": nib,
      "name": name,
      "email": email,
      "phoneNumber": phoneNumber,
      "password": password,
    };
  }
}