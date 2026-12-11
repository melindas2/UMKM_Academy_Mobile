import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:umkm_academy/app.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  await dotenv.load(fileName: ".env");
  FlutterError.onError = (details) {
    /* debugPrint('FLUTTER ERROR: ${details.exceptionAsString()}');
    debugPrint('STACK: ${details.stack}'); */
  };
  runApp(const UMKMAcademy());
}