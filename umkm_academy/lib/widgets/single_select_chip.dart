import 'package:flutter/material.dart';

class SingleSelectChip extends StatelessWidget {
  final String name;
  final bool isSelected;
  final VoidCallback onSelected;

  const SingleSelectChip({
    super.key,
    required this.name,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(
        name,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      selectedColor: Colors.black,
      checkmarkColor: Colors.white,
    );
  }
}