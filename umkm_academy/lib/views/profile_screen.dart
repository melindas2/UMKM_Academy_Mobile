import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              children: [
                Text("Profile Screen"),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: SizedBox(
                    width: 150,
                    height: 150,
                    child: Image.network("https://cdn.pixabay.com/photo/2021/12/12/20/00/play-6865967_1280.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text("Foxy Bara", 
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20
                  ),
                ),
                Text("Level 1", 
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 20
                  ),
                ),
                const SizedBox(height: 16),
                Text("Edit Passsword"),
                Container(
                  //Text("Ediit"),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    border: Border(
                      bottom: BorderSide(
                      color: Colors.grey, // Choose your border color
                      width: 3.0,        // Choose your border width
                    ),
                    )
                  ),
                )
              ],
            ),
          ) 
        ], 
      ),
    );
  }
}