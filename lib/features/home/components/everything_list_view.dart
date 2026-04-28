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
                padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
                separatorBuilder: (context, index) => Gap(AppSizes.h12),
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Container(
                    width: AppSizes.w205,
                    height: AppSizes.h110,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: AppSizes.w1,
                        color: AppColors.bg2,
                      ),
                      borderRadius: BorderRadius.circular(AppSizes.r8),
                      color: AppColors.text1,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(AppSizes.r8),
                      child: Stack(
                        alignment: Alignment.bottomLeft,
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              AppAssets.homePlaceholder,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  AppAssets.homePlaceholder,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                          Container(
                            height: AppSizes.h100,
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
                            bottom: AppSizes.h12,
                            left: AppSizes.w12,
                            right: AppSizes.w12,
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
                                    fontSize: AppSizes.sp15,
                                    color: AppColors.text4,
                                  ),
                                ),
                                Gap(AppSizes.h6),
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
                                        ).copyWith(fontSize: AppSizes.sp10),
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
              padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
              separatorBuilder: (context, index) => Gap(AppSizes.h12),
              scrollDirection: Axis.horizontal,
              itemCount: p.everything.take(10).length,
              itemBuilder: (context, index) {
                final ArticleModel article = p.everything[index];
                return GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => NewsDetailsScreen(article: article),
                    ),
                  ),
                  child: Container(
                    width: AppSizes.w205,
                    height: AppSizes.h110,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: AppSizes.w1,
                        color: AppColors.bg2,
                      ),
                      borderRadius: BorderRadius.circular(AppSizes.r8),
                      color: AppColors.text1,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(AppSizes.r8),
                      child: Stack(
                        alignment: Alignment.bottomLeft,
                        children: [
                          Positioned.fill(
                            child: CustomCachedNetworkImage(
                              imageUrl: article.urlToImage,
                            ),
                          ),
                          Container(
                            height: AppSizes.h100,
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
                            bottom: AppSizes.h12,
                            left: AppSizes.w12,
                            right: AppSizes.w12,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  article.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.schibstedGrotesk(
                                    fontWeight: FontWeight.w700,
                                    fontSize: AppSizes.sp15,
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
                                        article.author,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppFonts.time12regular(context),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        article.publishedAt.formatDate(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppFonts.time12regular(
                                          context,
                                        ).copyWith(fontSize: AppSizes.sp10),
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
