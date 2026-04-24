import 'package:umkm_academy/utils/date_time.dart';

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
  final bool isUpcoming;
  final String seminarId;
  final DateTime? dateTime;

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
    required this.isUpcoming,
    required this.seminarId,
    this.dateTime,
  });

  factory SeminarModel.fromJson(Map<String, dynamic> json) {
    DateTime? dt;

    if (json['date_time'] != null && json['date_time']['_seconds'] != null) {
      dt = DateTime.fromMillisecondsSinceEpoch(
        json['date_time']['_seconds'] * 1000,
      );
    }

    String formattedDate = '';
    String formattedTime = '';

    if (json['date_time'] != null && json['date_time']['_seconds'] != null) {
      DateTime dt = DateTime.fromMillisecondsSinceEpoch(
        json['date_time']['_seconds'] * 1000,
      );

      // Date format 12 April 2026
      formattedDate = "${dt.day} ${getMonthName(dt.month)} ${dt.year}";

      // Time format 09.00 / 14.30
      formattedTime =
          "${dt.hour.toString().padLeft(2, '0')}.${dt.minute.toString().padLeft(2, '0')}";
    }
    
    return SeminarModel(
      id: json['id'] ?? '',
      seminarName: json['seminar_name'] ?? '',
      description: json['description'] ?? '',
      locationAddress: json['location_address'] ?? '',
      locationCity: json['location_city'] ?? '',
      institutionName: json['institution_name'] ?? '',
      institutionLogoUrl: json['institution_logo_url'] ?? '',
      teacherName: json['teacher_name'] ?? '',
      teacherPhotoUrl: json['teacher_photo_url'] ?? '',
      isEnrolled: json['is_enrolled'] ?? false,
      isUpcoming: json['is_upcoming'] ?? false,
      seminarId: json["seminar_id"] ?? json["id"] ?? '',
      dateTime: dt,
    );
  }
}
