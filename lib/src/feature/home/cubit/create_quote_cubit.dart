import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:quotes_project/src/feature/home/repository/home_repository.dart';

part 'create_quote_state.dart';

class CreateQuoteCubit extends Cubit<CreateQuoteState> {
  CreateQuoteCubit() : super(const CreateQuoteInitial());

  Future<void> pickImage() async {
    try {
      final result = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
      if (result == null) return;
      emit(CreateQuoteInitial(image: File(result.path)));
    } catch (_) {
      // * foydalanuvchi bekor qilsa hech narsa o'zgarmaydi
    }
  }

  void clearImage() => emit(const CreateQuoteInitial());

  Future<void> createQuote(String quote, String author) async {
    emit(const CreateQuoteLoading());
    try {
      await HomeRepository.createQuote(quote: quote, author: author);
      emit(const CreateQuoteCreated());
    } catch (_) {
      emit(const CreateQuoteFailure());
    }
  }
}
