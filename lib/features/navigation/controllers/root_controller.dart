// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:newst/imports.dart';

class RootController extends ChangeNotifier with NotifyListnersMixin {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(),
    SearchScreen(),
    BookmarkScreen(),
    ProfileScreen(),
  ];

  int get currentIndex => _currentIndex;
  List<Widget> get screens => _screens;
  bool isSelectedScreen(int index) => _currentIndex == index;
  Widget get currenScreen => _screens[currentIndex];

  set currentIndex(int value) {
    _currentIndex = value;
    notifyListeners();
  }
}

class RootState extends Equatable {
  final int currentIndex;

  const RootState({required this.currentIndex});

  bool isSelectedScreen(int index) => currentIndex == index;

  RootState copyWith({int? currentIndex}) {
    return RootState(currentIndex: currentIndex ?? this.currentIndex);
  }

  @override
  List<Object?> get props => [currentIndex];
}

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
