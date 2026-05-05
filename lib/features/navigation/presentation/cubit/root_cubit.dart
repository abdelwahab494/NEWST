import 'package:newst/imports.dart';

part 'root_state.dart';

class RootCubit extends Cubit<RootState> {
  RootCubit() : super(RootState(currentIndex: 0));

  void changeIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }
}
