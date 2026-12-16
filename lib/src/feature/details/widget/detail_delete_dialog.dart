import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/feature/details/cubit/detail_state.dart';
import 'package:toastification/toastification.dart';

class DeleteQuoteDialog extends StatelessWidget {
  final String id;

  const DeleteQuoteDialog({super.key, required this.id});

  static Future<void> show(BuildContext context, String id) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      builder: (_) => DeleteQuoteDialog(id: id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = context.palette;

    return BlocProvider(
      create: (_) => DetailCubit(),
      child: BlocConsumer<DetailCubit, DetailState>(
        listener: (context, state) {
          if (state is DetailDeletedState || state is DetailErrorState) {
            final deleted = state is DetailDeletedState;
            final navigator = Navigator.of(context);
            navigator.pop(); // ! dialogni yopish
            navigator.pop(); // ! detail ekrandan chiqish
            Toastification().show(
              type: deleted
                  ? ToastificationType.success
                  : ToastificationType.error,
              style: ToastificationStyle.minimal,
              title: Text(
                deleted
                    ? 'Quote deleted'
                    : 'Could not delete the quote. Try again.',
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is DetailLoadingState;

          return AlertDialog(
            backgroundColor: scheme.surface,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            title: const Text(
              'Delete quote?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            content: Text(
              'This quote will be permanently removed. This action cannot be undone.',
              style: TextStyle(fontSize: 14, height: 1.4, color: palette.muted),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => context.read<DetailCubit>().delete(id),
                style: TextButton.styleFrom(foregroundColor: scheme.error),
                child: isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Delete'),
              ),
            ],
          );
        },
      ),
    );
  }
}
