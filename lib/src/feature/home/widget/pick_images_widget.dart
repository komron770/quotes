import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/feature/home/cubit/create_quote_cubit.dart';

class PickImageWidget extends StatelessWidget {
  final File? image;

  const PickImageWidget({super.key, this.image});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () => context.read<CreateQuoteCubit>().pickImage(),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: palette.border),
        ),
        child: image == null
            ? Row(
                children: [
                  Icon(Icons.image_outlined, size: 20, color: palette.muted),
                  const SizedBox(width: 12),
                  Text(
                    'Add an image (optional)',
                    style: TextStyle(fontSize: 15, color: palette.muted),
                  ),
                ],
              )
            : Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      image!,
                      width: 52,
                      height: 52,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Image selected',
                      style: TextStyle(fontSize: 15, color: palette.muted),
                    ),
                  ),
                  IconButton(
                    onPressed: () =>
                        context.read<CreateQuoteCubit>().clearImage(),
                    tooltip: 'Remove image',
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: scheme.onSurface,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
