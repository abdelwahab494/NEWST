part of 'root_cubit.dart';

class RootState extends Equatable {
  final int currentIndex;

  RootState({required this.currentIndex});

  bool isSelectedScreen(int index) => currentIndex == index;

  final List<Widget> screens = [
    HomePage(),
    SearchPage(),
    SavesPage(),
    ProfileScreen(),
  ];

  RootState copyWith({int? currentIndex}) {
    return RootState(currentIndex: currentIndex ?? this.currentIndex);
  }

  @override
  List<Object?> get props => [currentIndex, screens];
}
