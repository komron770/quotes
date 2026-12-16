import 'package:flutter/material.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/feature/details/widget/detail_delete_dialog.dart';

class QuoteDetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String id;

  const QuoteDetailAppBar({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AppBar(
      leading: IconButton(
        onPressed: () => Navigator.maybePop(context),
        tooltip: 'Back',
        icon: const Icon(Icons.arrow_back_rounded),
      ),
      title: Text(
        'Quote',
        style: AppTheme.display(size: 22, color: scheme.onSurface),
      ),
      actions: [
        IconButton(
          onPressed: () => DeleteQuoteDialog.show(context, id),
          tooltip: 'Delete',
          icon: const Icon(Icons.delete_outline_rounded),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
