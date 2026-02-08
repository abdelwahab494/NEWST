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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
