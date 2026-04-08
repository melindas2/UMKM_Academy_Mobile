class SeminarModel {
  final String id;
  final String? image;
  final String? seminarName;
  final String? description;
  final String? seminarDate;
  final String? seminarTime;
  final String? locationAddress;
  final String? locationCity;
  final String? institutionName;
  final String? institutionLogoUrl;
  final String? teacherName;
  final String? teacherPhotoUrl;
  final bool? isEnrolled;

  SeminarModel({
    required this.id,
    required this.seminarName,
    this.image,
    this.description,
    this.seminarDate,
    this.seminarTime,
    this.locationAddress,
    this.locationCity,
    this.institutionName,
    this.institutionLogoUrl,
    this.teacherName,
    this.teacherPhotoUrl,
    this.isEnrolled = false,
  });

  factory SeminarModel.fromJson(Map<String, dynamic> json) {
    String formattedDate = '';
    String formattedTime = '';

    if (json['date_time'] != null && json['date_time']['_seconds'] != null) {
      DateTime dt = DateTime.fromMillisecondsSinceEpoch(
        json['date_time']['_seconds'] * 1000,
      );
      formattedDate = "${dt.day}-${dt.month}-${dt.year}";
      formattedTime = "${dt.hour}:${dt.minute.toString().padLeft(2, '0')}";
    }
    return SeminarModel(
      id: json['id'] ?? '',
      seminarName: json['seminar_name'] ?? '',
      description: json['description'] ?? '',
      seminarDate: formattedDate,
      seminarTime: formattedTime,
      locationAddress: json['location_address'] ?? '',
      locationCity: json['location_city'] ?? '',
      institutionName: json['institution_name'] ?? '',
      institutionLogoUrl: json['institution_logo_url'] ?? '',
      teacherName: json['teacher_name'] ?? '',
      teacherPhotoUrl: json['teacher_photo_url'] ?? '',
      isEnrolled: json['is_enrolled'] ?? false,
    );
  }
}
