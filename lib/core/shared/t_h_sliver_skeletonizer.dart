import 'package:newst/imports.dart';
import 'package:skeletonizer/skeletonizer.dart';

class THSliverSkeletonizer extends StatelessWidget {
  const THSliverSkeletonizer({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverSkeletonizer(
      effect: ShimmerEffect(
        baseColor: Colors.grey.shade500,
        highlightColor: Colors.white,
      ),
      child: SliverList.separated(
        itemCount: 6,
        separatorBuilder: (context, index) => Gap(12),
        itemBuilder: (context, index) {
          return IntrinsicHeight(
            child: Row(
              spacing: 8,
              children: [
                Container(
                  width: 142.w,
                  height: 85.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    image: DecorationImage(
                      image: AssetImage(AppImages.placeholder),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          "I/Choreographer( 6399): Skipped 34 frames!  The application may be doing too much work on its main thread.",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppFonts.time16regular(
                            context,
                          ).copyWith(fontSize: 14.sp, fontWeight: FontWeight.w600),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                "I/Choreographer( 6399): Skipped 34 frames!  The application may be doing too much work on its main thread.",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.time12regular(
                                  context,
                                ).copyWith(color: AppColors.text1),
                              ),
                            ),
                            Flexible(
                              child: Text(
                                DateTime.now().formatDate(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.time12regular(context).copyWith(
                                  fontSize: 10.sp,
                                  color: AppColors.text1,
                                ),
                              ),
                            ),
                            Flexible(
                              child: Icon(
                                Icons.bookmark,
                                color: AppColors.text2,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
