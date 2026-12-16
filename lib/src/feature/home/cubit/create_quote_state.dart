part of 'create_quote_cubit.dart';

abstract class CreateQuoteState {
  const CreateQuoteState();
}

class CreateQuoteInitial extends CreateQuoteState {
  final File? image;

  const CreateQuoteInitial({this.image});
}

class CreateQuoteLoading extends CreateQuoteState {
  const CreateQuoteLoading();
}

class CreateQuoteFailure extends CreateQuoteState {
  const CreateQuoteFailure();
}

class CreateQuoteCreated extends CreateQuoteState {
  const CreateQuoteCreated();
}
