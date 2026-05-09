import 'package:newst/imports.dart';

class ProfileRow extends StatelessWidget {
  const ProfileRow({
    super.key,
    required this.svgPicture,
    required this.title,
    this.trailing,
    this.isRed = false,
    this.onTap,
  });
  final String svgPicture;
  final String title;
  final Widget? trailing;
  final bool isRed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          SvgPicture.asset(
            svgPicture,
            colorFilter: ColorFilter.mode(
              isRed ? Colors.red : AppColors.text,
              BlendMode.srcIn,
            ),
          ),
          Gap(AppSizes.w16),
          Expanded(
            child: Text(
              title,
              style: AppFonts.time16regular(
                context,
              ).copyWith(color: isRed ? Colors.red : AppColors.text),
            ),
          ),
          trailing ??
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: isRed ? Colors.red : AppColors.text,
              ),
        ],
      ),
    );
  }
}
