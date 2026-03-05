class CourseModel {
  final String id;
  final int? total;
  final String name;
  final String? category;
  final String description;
  final int minimumPassingScore;
  final String? level;
  final String? prerequisite;

  CourseModel({
    required this.id,
    this.total,
    required this.name,
    required this.description,
    required this.minimumPassingScore,
    this.level,
    this.prerequisite,
    this.category
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] ?? '',
      total: json['total'],
      category: json["category"]?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      minimumPassingScore:
          int.tryParse(json['minimumPassingScore'].toString()) ?? 0,
      level: json['level'],
      prerequisite: json['prerequisite'],
    );
  }
}

class ModuleModel {
  final String id;
  final String name;

  ModuleModel({
    required this.id,
    required this.name,
  });

  factory ModuleModel.fromJson(Map<String, dynamic> json) {
    return ModuleModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
    );
  }
}

class MaterialModel {
  final String id;
  final String name;
  final String type;
  final String url;
  final String description;
  final int duration;

  MaterialModel({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.url,
    required this.duration,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) {
    return MaterialModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      url: json['url'] ?? '',
      duration: json['duration'] ?? 0,
    );
  }
}