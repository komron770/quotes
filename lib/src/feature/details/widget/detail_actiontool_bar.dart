import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/core/widget/app_like_button.dart';
import 'package:quotes_project/src/feature/details/widget/detail_circular_action_button.dart';
import 'package:toastification/toastification.dart';

class QuoteActionToolbar extends StatelessWidget {
  final bool isLiked;
  final int likesCount;
  final VoidCallback onLike;
  final String quoteText;
  final String author;

  const QuoteActionToolbar({
    super.key,
    required this.isLiked,
    required this.likesCount,
    required this.onLike,
    required this.quoteText,
    required this.author,
  });

  void _copy() {
    Clipboard.setData(ClipboardData(text: '“$quoteText”\n— $author'));
    Toastification().show(
      type: ToastificationType.success,
      style: ToastificationStyle.minimal,
      autoCloseDuration: const Duration(seconds: 2),
      title: const Text('Copied to clipboard'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppLikeButton(isLiked: isLiked, count: likesCount, onTap: onLike),
          QuoteCircularActionButton(
            icon: Icons.copy_rounded,
            tooltip: 'Copy',
            onTap: _copy,
          ),
        ],
      ),
    );
  }
}
