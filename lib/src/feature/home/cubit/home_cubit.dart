import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/core/utils/hive_servise.dart';
import 'package:quotes_project/src/feature/home/cubit/home_state.dart';
import 'package:quotes_project/src/feature/home/repository/home_repository.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeLoadingState());

  Future<void> getData() async {
    // ? yangilashda mavjud ro'yxatni yo'qotmaslik uchun
    if (state is! HomeSuccessState) emit(const HomeLoadingState());
    try {
      final quotes = await HomeRepository.fetchQuotes();
      if (isClosed) return;
      emit(HomeSuccessState(quotes: quotes));
    } catch (e) {
      if (isClosed) return;
      emit(HomeErrorState(message: e.toString()));
    }
  }

  /// Yoqtirish holatini o'zgartiradi (like <-> unlike).
  Future<void> toggleLike(String id) async {
    final current = state;
    if (current is! HomeSuccessState) return;

    final quotes = current.quotes
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
    final index = quotes.indexWhere((quote) => '${quote['id']}' == id);
    if (index == -1) return;

    final quote = quotes[index];
    final wasLiked = HiveService.isLiked(id);
    final likes = int.tryParse('${quote['likes']}') ?? 0;
    final nextLikes = wasLiked ? (likes > 0 ? likes - 1 : 0) : likes + 1;

    try {
      await HomeRepository.updateLikes(id, nextLikes);
    } catch (_) {
      return;
    }

    if (wasLiked) {
      await HiveService.removeLiked(id);
    } else {
      await HiveService.addLiked({...quote, 'likes': nextLikes});
    }

    quote['likes'] = nextLikes;
    quotes[index] = quote;
    if (isClosed) return;
    emit(HomeSuccessState(quotes: quotes));
  }
}
