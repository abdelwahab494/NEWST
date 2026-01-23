import 'package:newst/imports.dart';

class RootController extends ChangeNotifier {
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
