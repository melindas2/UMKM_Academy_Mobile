import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:umkm_academy/model/wilayah_model.dart';

class WilayahService {
  static Future<List<Region>> loadDistricts() async {
    final data = await rootBundle.loadString('assets/data/banten_districts.json');
    final decoded = json.decode(data) as List;

    return decoded.map((e) => Region.fromDistrict(e)).toList();
  }

  static Future<List<Region>> loadVillages() async {
    final data = await rootBundle.loadString('assets/data/banten_villages.json');
    final decoded = json.decode(data) as List;

    return decoded.map((e) => Region.fromVillage(e)).toList();
  }
}