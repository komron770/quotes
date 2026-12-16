import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/core/utils/hive_servise.dart';
import 'package:quotes_project/src/feature/details/cubit/detail_state.dart';
import 'package:quotes_project/src/feature/details/widget/detail_actiontool_bar.dart';
import 'package:quotes_project/src/feature/details/widget/detail_appbar.dart';
import 'package:quotes_project/src/feature/details/widget/detail_author_infocard.dart';
import 'package:quotes_project/src/feature/details/widget/detail_hero_card.dart';
import 'package:quotes_project/src/feature/home/repository/home_repository.dart';

class QuoteDetailScreen extends StatefulWidget {
  final Map<String, dynamic> quote;

  const QuoteDetailScreen({super.key, required this.quote});

  @override
  State<QuoteDetailScreen> createState() => _QuoteDetailScreenState();
}

class _QuoteDetailScreenState extends State<QuoteDetailScreen> {
  late final String _id;
  late final String _value;
  late final String _author;
  late bool _isLiked;
  late int _likes;

  @override
  void initState() {
    super.initState();
    _id = '${widget.quote['id']}';
    _value = (widget.quote['value'] ?? '').toString();
    _author = (widget.quote['author'] ?? 'Unknown').toString();
    _likes = int.tryParse('${widget.quote['likes']}') ?? 0;
    _isLiked = HiveService.isLiked(_id);
  }

  Future<void> _toggleLike() async {
    final wasLiked = _isLiked;
    final nextLikes = wasLiked ? (_likes > 0 ? _likes - 1 : 0) : _likes + 1;

    try {
      await HomeRepository.updateLikes(_id, nextLikes);
    } catch (_) {
      return;
    }

    if (wasLiked) {
      await HiveService.removeLiked(_id);
    } else {
      await HiveService.addLiked({
        'id': widget.quote['id'],
        'value': _value,
        'author': _author,
        'likes': nextLikes,
      });
    }

    if (!mounted) return;
    setState(() {
      _isLiked = !wasLiked;
      _likes = nextLikes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DetailCubit(),
      child: Scaffold(
        appBar: QuoteDetailAppBar(id: _id),
        body: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              QuoteHeroCard(value: _value, author: _author),
              const SizedBox(height: 14),
              AuthorInfoCard(author: _author),
              const SizedBox(height: 14),
              QuoteActionToolbar(
                isLiked: _isLiked,
                likesCount: _likes,
                onLike: _toggleLike,
                quoteText: _value,
                author: _author,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
