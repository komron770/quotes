part of 'detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  DetailCubit() : super(const DetailInitialState());

  Future<void> delete(String id) async {
    emit(const DetailLoadingState());
    try {
      await DetailRepository.delete(id);
      emit(const DetailDeletedState());
    } catch (_) {
      emit(const DetailErrorState());
    }
  }
}
