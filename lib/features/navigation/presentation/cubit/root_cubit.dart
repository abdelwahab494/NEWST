import 'package:newst/imports.dart';

part 'root_state.dart';

class RootCubit extends Cubit<RootState> {
  RootCubit() : super(RootState(currentIndex: 0));

  final List<Widget> screens = [
    HomeScreen(),
    SearchScreen(),
    BookmarkScreen(),
    ProfileScreen(),
  ];

  Widget get currentScreen => screens[state.currentIndex];

  void changeIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }
}
