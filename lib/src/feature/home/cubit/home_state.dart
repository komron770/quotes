abstract class HomeState {
  const HomeState();
}

class HomeLoadingState extends HomeState {
  const HomeLoadingState();
}

class HomeErrorState extends HomeState {
  final String message;

  const HomeErrorState({required this.message});
}

class HomeSuccessState extends HomeState {
  final List<dynamic> quotes;

  const HomeSuccessState({required this.quotes});
}
