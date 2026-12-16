import 'package:flutter/material.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';

class QuoteHeroCard extends StatelessWidget {
  final String value;
  final String author;

  const QuoteHeroCard({super.key, required this.value, required this.author});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '“$value”',
            style: AppTheme.quote(
              size: 22,
              height: 1.6,
              color: scheme.onSurface,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Container(width: 22, height: 1, color: palette.border),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  author,
                  style: TextStyle(fontSize: 15, color: palette.muted),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
