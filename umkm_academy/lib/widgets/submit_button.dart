import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String buttonText;
  final Color? color;
  final bool isLoading; 

  const SubmitButton({
    super.key, 
    this.onTap, 
    required this.buttonText,  
    this.color = Colors.blueAccent,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          vertical: 12.0,
          horizontal: 32.0,
        ),
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: isLoading ? null : onTap,
      child: Text(
        buttonText,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
    ),
  );
  }
}