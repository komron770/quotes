import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/feature/details/repository/details_repository.dart';

part 'detail_cubit.dart';

abstract class DetailState {
  const DetailState();
}

class DetailInitialState extends DetailState {
  const DetailInitialState();
}

class DetailLoadingState extends DetailState {
  const DetailLoadingState();
}

class DetailDeletedState extends DetailState {
  const DetailDeletedState();
}

class DetailErrorState extends DetailState {
  const DetailErrorState();
}
