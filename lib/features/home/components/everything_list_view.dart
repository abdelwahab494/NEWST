import 'package:newst/imports.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EverythingListView extends StatelessWidget {
  const EverythingListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, p, child) {
        switch (p.everythingStatus) {
          case RequestStatusEnum.loading:
            return Skeletonizer(
              effect: ShimmerEffect(
                baseColor: Colors.grey.shade500,
                highlightColor: Colors.white,
              ),
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16),
                separatorBuilder: (context, index) => Gap(12),
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    width: 205.w,
                    height: 110.h,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1.w, color: AppColors.bg2),
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.text1,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(8),
                      child: Stack(
                        alignment: Alignment.bottomLeft,
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              AppImages.placeholder,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  AppImages.placeholder,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                          Container(
                            height: 100.h,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.black.onOpacity(0.9),
                                  Colors.black.onOpacity(0.6),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 12,
                            left: 12,
                            right: 12,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  "20 packages have newer versions incompatible with dependency constraints",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.schibstedGrotesk(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15.sp,
                                    color: AppColors.text4,
                                  ),
                                ),
                                Gap(6),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        "UnKnown",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppFonts.time12regular(context),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        DateTime.now().formatDate(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppFonts.time12regular(
                                          context,
                                        ).copyWith(fontSize: 10.sp),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          case RequestStatusEnum.loaded:
            return ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              separatorBuilder: (context, index) => Gap(12),
              scrollDirection: Axis.horizontal,
              itemCount: p.everything.take(10).length,
              itemBuilder: (context, index) {
                final ArticleModel artical = p.everything[index];
                return Container(
                  width: 205.w,
                  height: 110.h,
                  decoration: BoxDecoration(
                    border: Border.all(width: 1.w, color: AppColors.bg2),
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.text1,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        Positioned.fill(
                          child: CustomCachedNetworkImage(
                            imageUrl: artical.urlToImage,
                          ),
                        ),
                        Container(
                          height: 100.h,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.onOpacity(0.9),
                                Colors.black.onOpacity(0.6),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          left: 12,
                          right: 12,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                artical.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.schibstedGrotesk(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15.sp,
                                  color: AppColors.text4,
                                ),
                              ),
                              Gap(6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      artical.author,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppFonts.time12regular(context),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      artical.publishedAt.formatDate(),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppFonts.time12regular(
                                        context,
                                      ).copyWith(fontSize: 10.sp),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          case RequestStatusEnum.error:
            return Center(child: Text("Error"));
        }
      },
    );
  }
}
