import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:umkm_academy/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(const UMKMAcademy());
}