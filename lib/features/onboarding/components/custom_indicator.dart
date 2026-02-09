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
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8.h,
            width: isActive ? 24.w : 8.w,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : AppColors.text3,
              borderRadius: BorderRadius.circular(20),
            ),
          );
        }),
      ),
    );
  }
}
