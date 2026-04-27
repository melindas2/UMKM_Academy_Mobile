import 'package:flutter/material.dart';
import 'package:umkm_academy/model/seminar_model.dart';
import 'package:umkm_academy/services/seminar_service.dart';

class SeminarViewModel extends ChangeNotifier {
  // setter getter seminar
  List<SeminarModel> _seminars = [];
  List<SeminarModel> get seminars => _seminars;

  /// Setter getter for loading and error
  bool _isLoadingSeminar = false;
  String? _error;

  bool get isLoadingSeminar => _isLoadingSeminar;
  String? get error => _error;

  bool _isEnrolling = false;
  bool get isEnrolling => _isEnrolling;

  Future<void> fetchSeminars() async {
    _isLoadingSeminar = true;
    notifyListeners();

    try {
      _seminars = await SeminarService.getSeminars();
    } catch (e) {
      _error = e.toString();
    }

    _isLoadingSeminar = false;
    notifyListeners();
  }

  Future<void> fetchSeminarById(String seminarId) async {
    _isLoadingSeminar = true;
    notifyListeners();

    try {
      final seminar = await SeminarService.getSeminarById(seminarId);
      _seminars = [seminar];
    } catch (e) {
      _error = e.toString();
    }

    _isLoadingSeminar = false;
    notifyListeners();
  }

  Future<bool> enrollToSeminar(String seminarId) async {
    _isEnrolling = true;
    _error = null;
    notifyListeners();

    try {
      await SeminarService.enrollToSeminar(seminarId);
      // Update the local seminar object so UI reflects enrollment immediately
      _seminars = _seminars.map((s) {
        if (s.id == seminarId) {
          return SeminarModel(
            id: s.id,
            seminarName: s.seminarName,
            image: s.image,
            description: s.description,
            seminarDate: s.seminarDate,
            seminarTime: s.seminarTime,
            locationAddress: s.locationAddress,
            locationCity: s.locationCity,
            institutionName: s.institutionName,
            institutionLogoUrl: s.institutionLogoUrl,
            teacherName: s.teacherName,
            teacherPhotoUrl: s.teacherPhotoUrl,
            isEnrolled: true,
            isUpcoming: s.isUpcoming,
            seminarId: s.seminarId
          );
        }
        return s;
      }).toList();

      _isEnrolling = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isEnrolling = false;
      notifyListeners();
      return false;
    }
  } 

  //bool _isEnrollingLoading = false;
  bool isEnrolled = false;
  String? _enrollError;
  String? get enrollError => _enrollError;

  Future<void> getSeminarHistory() async {
    _isLoadingSeminar = true;
    notifyListeners();

    try {
      _seminars = await SeminarService.seminarEnrollmentHistory();
    } catch (e) {
      _error = e.toString();
    }

    _isLoadingSeminar = false;
    notifyListeners();
  }

  Future<bool> unenrollSeminar(String seminarId) async {
  try {
    //print('Unenrolling seminarId: $seminarId');
    await SeminarService.unenrollSeminar(seminarId);
     //print('Unenroll success');
    _seminars.removeWhere((s) => s.seminarId == seminarId);
    notifyListeners();

    return true;
  } catch (e) {
    //print('Unenroll error: $e');
    _error = e.toString();
    notifyListeners();
    return false;
  }
}
}
