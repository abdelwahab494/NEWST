import 'package:intl/intl.dart';
import 'package:newst/imports.dart';

class AppFonts {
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

  static String formatDate({
    required DateTime dateTime,
    required FormatDateEnum formatType,
  }) {
    final date = DateFormat('yyyy-MM-dd').format(dateTime);
    final time = DateFormat('h:mm a').format(dateTime);
    final diff = DateTime.now().difference(dateTime);

    switch (formatType) {
      case FormatDateEnum.dateOnly:
        return date;
      case FormatDateEnum.dateTime:
        return "$date • $time";
      case FormatDateEnum.difference:
        if (diff.inMinutes < 60) {
          return "${diff.inMinutes} min ago";
        } else if (diff.inHours < 24) {
          return "${diff.inHours} hours ago";
        } else {
          return "${diff.inDays} days ago";
        }
    }
  }
}
