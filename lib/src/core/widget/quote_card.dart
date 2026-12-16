import 'package:flutter/material.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/core/widget/app_like_button.dart';

/// Iqtibos kartasi: yumshoq chegara, soya yo'q.
class QuoteCard extends StatelessWidget {
  final String value;
  final String author;
  final int likes;
  final bool isLiked;
  final VoidCallback onLike;
  final VoidCallback onTap;

  const QuoteCard({
    super.key,
    required this.value,
    required this.author,
    required this.likes,
    required this.isLiked,
    required this.onLike,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = context.palette;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '“$value”',
                  style: AppTheme.quote(
                    size: 19,
                    height: 1.55,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '— $author',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 14, color: palette.muted),
                      ),
                    ),
                    AppLikeButton(
                      isLiked: isLiked,
                      count: likes,
                      onTap: onLike,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
