import 'package:newst/imports.dart';

class NormalSliverAppbar extends StatelessWidget {
  const NormalSliverAppbar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: Text(title, style: AppFonts.time16bold(context)),
      centerTitle: true,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Icon(Icons.arrow_back_ios_new),
      ),
      toolbarHeight: AppSizes.h60,
    );
  }
}
