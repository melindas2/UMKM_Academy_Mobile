import 'package:flutter/material.dart';
import 'package:umkm_academy/model/wilayah_model.dart';
import 'package:umkm_academy/utils/app_colors.dart';

class SearchableDropdownField extends StatefulWidget {
  final String label;
  final String hint;
  final IconData prefixIcon;
  final List<Regency> data;
  final Function(Regency?) onSelected;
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
  State<SearchableDropdownField> createState() => _SearchableDropdownFieldState();
}

class _SearchableDropdownFieldState extends State<SearchableDropdownField> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  bool _listenerAdded = false;
  bool _initialSyncDone = false;

  @override
  void dispose() {
    if (_internalFocusNode != null && _listenerAdded) {
      _internalFocusNode!.removeListener(_onFocusChange);
    }
    super.dispose();
  }

  void _onFocusChange() {
    if (_internalFocusNode == null || _internalController == null) return;
    if (!_internalFocusNode!.hasFocus) {
      final match = widget.data.any((item) =>
          item.name.toLowerCase() == _internalController!.text.toLowerCase());
      if (!match) {
        _internalController!.clear();
        widget.controller.clear();
        widget.onSelected(null);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Autocomplete<Regency>(
      // REMOVE initialValue
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (!widget.enabled) return const Iterable.empty();
        if (textEditingValue.text.isEmpty) return widget.data;
        return widget.data.where((item) =>
            item.name.toLowerCase().contains(
              textEditingValue.text.toLowerCase(),
            ));
      },
      displayStringForOption: (option) => option.name,
      fieldViewBuilder: (context, textController, focusNode, onEditingComplete) {
        _internalController = textController;
        _internalFocusNode = focusNode;

        if (!_listenerAdded) {
          focusNode.addListener(_onFocusChange);
          _listenerAdded = true;
        }

        // Only sync ONCE on first load
        if (!_initialSyncDone && widget.controller.text.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && textController.text != widget.controller.text) {
              textController.text = widget.controller.text;
              _initialSyncDone = true;
            }
          });
        }

        return TextFormField(
          controller: textController,
          focusNode: focusNode,
          validator: widget.validator,
          enabled: widget.enabled,
          style: const TextStyle(fontSize: 15),
          onChanged: (_) => widget.onSelected(null),
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: Icon(widget.prefixIcon, size: 18, color: Colors.grey),
            suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
            filled: true,
            fillColor: widget.enabled ? Colors.white : Colors.grey.shade100,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.buttonColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        );
      },
      onSelected: (selection) {
        widget.controller.text = selection.name;
        widget.onSelected(selection);
      },
    );
  }
}