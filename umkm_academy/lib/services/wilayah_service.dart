import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:umkm_academy/model/wilayah_model.dart';

class WilayahService {
  static Future<List<Regency>> loadRegencies() async {
    final data = await rootBundle.loadString('assets/data/banten_regencies_cities.json');
    final decoded = json.decode(data) as List;

    return decoded.map((e) => Regency.fromRegency(e)).toList();
  }
  static Future<List<Regency>> loadDistricts() async {
    final data = await rootBundle.loadString('assets/data/banten_districts.json');
    final decoded = json.decode(data) as List;

    return decoded.map((e) => Regency.fromDistrict(e)).toList();
  }

  static Future<List<Regency>> loadVillages() async {
    final data = await rootBundle.loadString('assets/data/banten_villages.json');
    final decoded = json.decode(data) as List;

    return decoded.map((e) => Regency.fromVillage(e)).toList();
  }
}