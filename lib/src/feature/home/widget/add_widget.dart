import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/feature/home/cubit/create_quote_cubit.dart';
import 'package:quotes_project/src/feature/home/widget/input_widget.dart';
import 'package:quotes_project/src/feature/home/widget/pick_images_widget.dart';
import 'package:toastification/toastification.dart';

class AddQuoteWidget extends StatefulWidget {
  const AddQuoteWidget({super.key});

  @override
  State<AddQuoteWidget> createState() => _AddQuoteWidgetState();
}

class _AddQuoteWidgetState extends State<AddQuoteWidget> {
  final TextEditingController _quoteController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();

  @override
  void dispose() {
    _quoteController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  void _showToast(ToastificationType type, String message) {
    Toastification().show(
      type: type,
      style: ToastificationStyle.minimal,
      autoCloseDuration: const Duration(seconds: 4),
      title: Text(message),
    );
  }

  void _close() {
    final hasText =
        _quoteController.text.trim().isNotEmpty ||
        _authorController.text.trim().isNotEmpty;

    if (!hasText) {
      Navigator.pop(context);
      return;
    }

    final scheme = Theme.of(context).colorScheme;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Discard changes?',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        content: const Text('Your unsaved quote will be lost.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Keep editing'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
            child: Text('Discard', style: TextStyle(color: scheme.error)),
          ),
        ],
      ),
    );
  }

  void _submit() {
    final quote = _quoteController.text.trim();
    final author = _authorController.text.trim();

    if (quote.isEmpty || author.isEmpty) {
      _showToast(
        ToastificationType.error,
        'Please fill in both the quote and the author.',
      );
      return;
    }

    context.read<CreateQuoteCubit>().createQuote(quote, author);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = context.palette;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return BlocProvider(
      create: (_) => CreateQuoteCubit(),
      child: BlocConsumer<CreateQuoteCubit, CreateQuoteState>(
        listener: (context, state) {
          if (state is CreateQuoteFailure) {
            _showToast(
              ToastificationType.error,
              'Could not create the quote. Try again.',
            );
          } else if (state is CreateQuoteCreated) {
            _showToast(ToastificationType.success, 'Quote created.');
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          final isLoading = state is CreateQuoteLoading;

          return Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: BoxDecoration(color: scheme.surface),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: palette.border,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'New quote',
                          style: AppTheme.display(
                            size: 22,
                            color: scheme.onSurface,
                          ),
                        ),
                        IconButton(
                          onPressed: _close,
                          tooltip: 'Close',
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    InputWidget(
                      controller: _quoteController,
                      hint: 'Write the quote…',
                      maxLines: 5,
                    ),
                    const SizedBox(height: 12),
                    InputWidget(
                      controller: _authorController,
                      hint: 'Author',
                      maxLines: 1,
                      prefixIcon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: 12),
                    PickImageWidget(
                      image: state is CreateQuoteInitial ? state.image : null,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 52,
                      child: FilledButton(
                        onPressed: isLoading ? null : _submit,
                        style: FilledButton.styleFrom(
                          backgroundColor: scheme.primary,
                          foregroundColor: scheme.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Save quote',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
