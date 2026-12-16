import 'package:flutter/material.dart';
import 'package:quotes_project/src/core/router/app_router.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/core/utils/hive_servise.dart';
import 'package:quotes_project/src/core/widget/quote_card.dart';
import 'package:quotes_project/src/feature/home/repository/home_repository.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  Future<void> _unlike(String id, int likes) async {
    try {
      await HomeRepository.updateLikes(id, likes > 0 ? likes - 1 : 0);
    } catch (_) {
      // * serverga yetib bormasa ham lokal holat o'zgaradi
    }
    await HiveService.removeLiked(id);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Favorites',
          style: AppTheme.display(size: 28, color: scheme.onSurface),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: HiveService.listenable(),
        builder: (context, _, _) {
          final liked = HiveService.getLikedQuotes();

          if (liked.isEmpty) {
            return const _EmptyFavorites();
          }

          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
            itemCount: liked.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final quote = Map<String, dynamic>.from(liked[index]);
              final id = '${quote['id']}';
              final likes = int.tryParse('${quote['likes']}') ?? 0;

              return QuoteCard(
                value: (quote['value'] ?? '').toString(),
                author: (quote['author'] ?? 'Unknown').toString(),
                likes: likes,
                isLiked: true,
                onLike: () => _unlike(id, likes),
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRouter.detail,
                  arguments: quote,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 42),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 36,
              color: palette.muted,
            ),
            const SizedBox(height: 16),
            Text(
              'No favorites yet',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Tap the heart on any quote to save it here.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, height: 1.4, color: palette.muted),
            ),
          ],
        ),
      ),
    );
  }
}
