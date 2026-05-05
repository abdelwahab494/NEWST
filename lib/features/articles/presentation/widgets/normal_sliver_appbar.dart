import 'package:newst/imports.dart';

class NormalSliverAppbar extends StatelessWidget {
  const NormalSliverAppbar({
    super.key,
    required this.title,
    this.isLeading = true,
    this.isPinned = true,
  });
  final String title;
  final bool isLeading;
  final bool isPinned;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.bg2,
      title: Text(title, style: AppFonts.time16bold(context)),
      centerTitle: true,
      leading: isLeading
          ? IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.arrow_back_ios_new),
            )
          : null,
      toolbarHeight: AppSizes.h60,
      pinned: isPinned,
      scrolledUnderElevation: 0,
      elevation: 0,
    );
  }
}
