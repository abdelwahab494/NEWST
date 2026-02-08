import 'package:newst/imports.dart';

extension OpacityExtension on Color {
  Color onOpacity(double opacity) {
    return withAlpha((opacity * 225).round());
  }
}
