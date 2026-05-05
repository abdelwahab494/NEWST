import 'package:newst/imports.dart';

extension HtmlParserExtension on String {
  String get removeHtmlTags {
    final document = parse(this);
    return document.body?.text.trim() ?? '';
  }
}
