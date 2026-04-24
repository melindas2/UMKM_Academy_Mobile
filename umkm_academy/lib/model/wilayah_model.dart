class Region {
  final int id;
  final String name;
  final int? parentId; // regency_id or district_id

  Region({
    required this.id,
    required this.name,
    this.parentId,
  });

  factory Region.fromDistrict(Map<String, dynamic> json) {
    return Region(
      id: json['id'],
      name: json['name'],
      parentId: json['regency_id'],
    );
  }

  factory Region.fromVillage(Map<String, dynamic> json) {
    return Region(
      id: json['id'],
      name: json['name'],
      parentId: json['district_id'],
    );
  }
}

class Village {
  final int id;
  final int districtId;
  final String name;

  Village({
    required this.id,
    required this.districtId,
    required this.name,
  });

  factory Village.fromJson(Map<String, dynamic> json) {
    return Village(
      id: json['id'],
      districtId: json['district_id'],
      name: json['name'],
    );
  }
}