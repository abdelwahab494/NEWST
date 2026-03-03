import 'package:newst/imports.dart';

mixin NotifyListnersMixin on ChangeNotifier {
  bool _isDispose = false;

  @override
  void notifyListeners() {
    if (_isDispose) return;
    super.notifyListeners();
  }

  @override
  void dispose() {
    _isDispose = true;
    super.dispose();
  }
}
