import 'package:flutter/material.dart';

class AppFonts {
  static TextStyle time20bold(BuildContext context) =>
      Theme.of(context).textTheme.displayMedium!;

  static TextStyle time16regular(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium!;

  static TextStyle time14bold(BuildContext context) =>
      Theme.of(context).textTheme.titleSmall!;

  static TextStyle time12regular(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall!;

  static TextStyle time14regular(BuildContext context) =>
      Theme.of(context).textTheme.labelSmall!;
}
