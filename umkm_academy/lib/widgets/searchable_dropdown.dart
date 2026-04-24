import 'package:flutter/material.dart';
import 'package:umkm_academy/model/wilayah_model.dart';
import 'package:umkm_academy/utils/app_colors.dart';

class SearchableDropdownField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData prefixIcon;
  final List<Region> data;
  final Function(Region?) onSelected;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final bool enabled;

  const SearchableDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    required this.data,
    required this.onSelected,
    required this.controller,
    this.validator,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Autocomplete<Region>(
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (!enabled) return const Iterable.empty();
        if (textEditingValue.text.isEmpty) {
          return data;
        }
        return data.where(
          (item) => item.name.toLowerCase().contains(
            textEditingValue.text.toLowerCase(),
          ),
        );
      },
      displayStringForOption: (option) => option.name,
      fieldViewBuilder:
          (context, textController, focusNode, onEditingComplete) {
            //controller.value = textController.value;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (controller.text.isNotEmpty &&
                  textController.text != controller.text) {
                textController.text = controller.text;
              }
            });
            return TextFormField(
              controller: textController,
              focusNode: focusNode,
              validator: validator,
              enabled: enabled,
              style: const TextStyle(fontSize: 15),
              decoration: InputDecoration(
                labelText: label,
                hintText: hint,
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                prefixIcon: Icon(prefixIcon, size: 18, color: Colors.grey),
                // Show a dropdown arrow as suffix hint
                suffixIcon: const Icon(
                  Icons.arrow_drop_down,
                  color: Colors.grey,
                ),
                filled: true,
                fillColor: enabled ? Colors.white : Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 0.5,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 0.5,
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 0.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: AppColors.buttonColor,
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.red, width: 1),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.red, width: 1.5),
                ),
              ),
              /* onChanged: (_) {
                onSelected(null);
              }, */
            );
          },
      onSelected: (selection) {
        controller.text = selection.name;
        onSelected(selection);
      },
    );
  }
}
