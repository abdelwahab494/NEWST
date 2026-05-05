import 'package:newst/imports.dart';

class ViewAllRow extends StatelessWidget {
  const ViewAllRow({
    super.key,
    required this.title,
    this.titleColor,
    required this.onTap,
  });
  final String title;
  final Color? titleColor;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.w16,
        vertical: AppSizes.h16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppFonts.time16bold(context).copyWith(color: titleColor),
          ),
          InkWell(
            onTap: onTap,
            child: Text(
              "view all",
              style: AppFonts.viewAll(
                context,
              ).copyWith(color: titleColor, decorationColor: titleColor),
            ),
          ),
        ],
      ),
    );
  }
}
