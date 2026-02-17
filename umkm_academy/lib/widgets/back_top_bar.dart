import 'package:flutter/material.dart';

class BackTopBar extends StatelessWidget {
  const BackTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.black,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Back button with padding
          IconButton( 
            icon: 
            Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 37.0,
              semanticLabel: 'Back Button',
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ) 
        ],
      ),
    );
  }
}