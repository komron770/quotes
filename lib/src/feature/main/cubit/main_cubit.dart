import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/feature/main/cubit/main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(const MainState());

  void changePage(int index) {
    if (index == state.currentIndex) return;
    emit(MainState(currentIndex: index));
  }
}
