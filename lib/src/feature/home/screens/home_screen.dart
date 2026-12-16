import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/core/router/app_router.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/core/utils/hive_servise.dart';
import 'package:quotes_project/src/core/widget/quote_card.dart';
import 'package:quotes_project/src/feature/home/cubit/home_cubit.dart';
import 'package:quotes_project/src/feature/home/cubit/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Quotes',
          style: AppTheme.display(size: 28, color: scheme.onSurface),
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: scheme.onSurface,
              ),
            );
          }

          if (state is HomeErrorState) {
            return _HomeMessage(
              icon: Icons.cloud_off_rounded,
              title: 'Could not load quotes',
              message: 'Check your internet connection and try again.',
              actionLabel: 'Try again',
              onAction: () => context.read<HomeCubit>().getData(),
            );
          }

          final quotes = (state as HomeSuccessState).quotes;

          return ValueListenableBuilder(
            valueListenable: HiveService.listenable(),
            builder: (context, _, _) {
              return RefreshIndicator(
                onRefresh: () => context.read<HomeCubit>().getData(),
                child: quotes.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(height: 160),
                          _EmptyQuotes(),
                        ],
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
                        itemCount: quotes.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final quote = Map<String, dynamic>.from(
                            quotes[index] as Map,
                          );
                          final id = '${quote['id']}';

                          return QuoteCard(
                            value: (quote['value'] ?? '').toString(),
                            author: (quote['author'] ?? 'Unknown').toString(),
                            likes: int.tryParse('${quote['likes']}') ?? 0,
                            isLiked: HiveService.isLiked(id),
                            onLike: () => context.read<HomeCubit>().toggleLike(id),
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRouter.detail,
                              arguments: quote,
                            ),
                          );
                        },
                      ),
              );
            },
          );
        },
      ),
    );
  }
}

class _EmptyQuotes extends StatelessWidget {
  const _EmptyQuotes();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.format_quote_rounded,
          size: 36,
          color: context.palette.muted,
        ),
        const SizedBox(height: 12),
        Text(
          'No quotes yet',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _HomeMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  const _HomeMessage({
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = context.palette;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 42),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 36, color: palette.muted),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: palette.muted,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: onAction,
              style: OutlinedButton.styleFrom(
                foregroundColor: scheme.onSurface,
                side: BorderSide(color: palette.border),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                actionLabel,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
