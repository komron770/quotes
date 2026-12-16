import 'package:flutter/material.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';

class InputWidget extends StatelessWidget {
  final String hint;
  final int maxLines;
  final IconData? prefixIcon;
  final TextEditingController controller;

  const InputWidget({
    super.key,
    required this.controller,
    required this.hint,
    required this.maxLines,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = context.palette;

    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      textCapitalization: TextCapitalization.sentences,
      style: TextStyle(fontSize: 15, height: 1.4, color: scheme.onSurface),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: palette.muted, fontSize: 15),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: palette.muted, size: 20)
            : null,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.onSurface, width: 1.2),
        ),
      ),
    );
  }
}
