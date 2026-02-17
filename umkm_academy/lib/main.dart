import 'package:flutter/material.dart';
import 'package:umkm_academy/views/home_screen.dart';
import 'package:umkm_academy/views/login_screen.dart';
import 'package:umkm_academy/views/module_detail_screen.dart';
import 'package:umkm_academy/views/module_list_screen.dart';
import 'package:umkm_academy/views/profile_screen.dart';
import 'package:umkm_academy/widgets/bottom_navbar.dart';

void main() {
  runApp(const UMKM());
}

class UMKMAcademy extends StatelessWidget {
  const UMKMAcademy({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BottomNavBar(),
    );
  }
}

class UMKM extends StatelessWidget {
  const UMKM({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: BottomNavBar());
  }
}