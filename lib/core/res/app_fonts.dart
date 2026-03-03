import 'package:newst/imports.dart';

class AppFonts {
  AppFonts._();

  static TextStyle time20bold(BuildContext context) =>
      Theme.of(context).textTheme.displayMedium!;

  static TextStyle time16regular(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium!;

  static TextStyle time16bold(BuildContext context) =>
      Theme.of(context).textTheme.displaySmall!;

  static TextStyle time14bold(BuildContext context) =>
      Theme.of(context).textTheme.titleSmall!;

  static TextStyle time12regular(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall!;

  static TextStyle time14regular(BuildContext context) =>
      Theme.of(context).textTheme.labelSmall!;

  static TextStyle viewAll(BuildContext context) =>
      Theme.of(context).textTheme.labelMedium!;
}
