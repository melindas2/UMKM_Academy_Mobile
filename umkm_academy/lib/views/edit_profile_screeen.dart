import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Profil"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama"),
            TextField(
              decoration: InputDecoration(
                hintText: "Masukkan nama Anda",
              ),
            ),
            SizedBox(height: 16.0),
            Text("Email"),
            TextField(
              decoration: InputDecoration(
                hintText: "Masukkan email Anda",
              ),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                // Handle save action
              },
              child: Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}