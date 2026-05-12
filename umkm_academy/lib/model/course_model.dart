class CourseModel {
  final String id;
  final int? total;
  final String name;
  final String? image;
  final String? category;
  final String description;
  final int minimumPassingScore;
  final int? level;
  final String? prerequisite;
  final bool? enrollable;
  final bool? prerequisiteMet;
  final String? institutionName;
  final String? teacherName;
  final String? institutionLogo;
  final String? teacherProfilePicture;
  final bool? hasAssessment;
  final bool? isPass;
  final String? prerequisiteName;
  final String? prerequisiteCourseId;
  final int? userScore;

  CourseModel({
    required this.id,
    this.total,
    required this.name,
    this.image,
    required this.description,
    required this.minimumPassingScore,
    this.level,
    this.prerequisite,
    this.category,
    this.enrollable,
    this.prerequisiteMet,
    this.institutionName,
    this.teacherName,
    this.institutionLogo,
    this.teacherProfilePicture,
    this.hasAssessment,
    this.isPass,
    this.prerequisiteName,
    this.prerequisiteCourseId,
    this.userScore,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    bool? parsedPass;
    final passValue =
        json['pass_status'] ?? json['pass']; // check both, for safety
    if (passValue is bool) {
      parsedPass = passValue;
    } else if (passValue != null) {
      parsedPass =
          passValue.toString().toLowerCase() == 'true' ||
          passValue.toString() == '1';
    }
    return CourseModel(
      id: json['id'] ?? '',
      total: json['total'],
      category: json["category"] ?? 'Non-kategori',
      name: json['course_name'] ?? '',
      image: json['course_picture'] ?? '',
      description: json['description'] ?? '',
      minimumPassingScore:
          int.tryParse(json['minimum_passing_score'].toString()) ?? 0,
      level: json['level'] is int
          ? json["level"]
          : int.tryParse(json['level'].toString()),
      prerequisite: json['prerequisite_course_id'],
      enrollable: json['enrollable'],
      prerequisiteMet: json['prerequisiteMet'] ?? false,
      institutionName:
          json['institution_name'] ?? 'Name Lembaga Tidak Tersedia',
      teacherName: json['teacher_name'] ?? 'Nama Guru Tidak Tersedia',
      institutionLogo: json['institution_logo'] ?? '',
      teacherProfilePicture: json['teacher_profile_picture'] ?? '',
      hasAssessment: json['hasAssessment'] ?? false,
      isPass: parsedPass,
      prerequisiteName: json['prerequisite_course_name'] ?? '',
      prerequisiteCourseId: json['prerequisite_course_id'] ?? '',
      userScore: json['score'] is int
          ? json['score']
          : int.tryParse(json['score'].toString()),
    );
  }
}

class ModuleModel {
  final String id;
  final String name;
  final int? order;
  final List<MaterialModel> materials;

  ModuleModel({required this.id, required this.name, this.order, required this.materials});

  factory ModuleModel.fromJson(Map<String, dynamic> json) {
    var materialsJson = json["materials"] as List? ?? [];

    List<MaterialModel> materialsList = materialsJson
        .map((m) => MaterialModel.fromJson(m))
        .toList();

    materialsList.sort(
      (a, b) => (a.order ?? 9999).compareTo(b.order ?? 9999),
    );

    return ModuleModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      order: json['order'],
      materials: materialsList,
    );
  }
}

class MaterialModel {
  final String id;
  final String name;
  final String type;
  final String url;
  final String description;
  final String duration;
  final int? order;

  MaterialModel({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.url,
    required this.duration,
    this.order,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) {
    return MaterialModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      url: json['url'] ?? '',
      duration: json['duration'] ?? '',
      order: json['order'],
    );
  }
}
