import 'package:newst/imports.dart';

class CustomIndicator extends StatelessWidget {
  final int currentIndex;
  final int count;

  const CustomIndicator({
    super.key,
    required this.currentIndex,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(count, (index) {
          final bool isActive = index == currentIndex;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.symmetric(horizontal: AppSizes.w4),
            height: AppSizes.h8,
            width: isActive ? AppSizes.w24 : AppSizes.w8,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : AppColors.text3,
              borderRadius: BorderRadius.circular(AppSizes.r20),
            ),
          );
        }),
      ),
    );
  }
}
