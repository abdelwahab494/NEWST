import 'package:newst/core/shared/t_h_sliver_skeletonizer.dart';
import 'package:newst/imports.dart';

class THSection extends StatelessWidget {
  const THSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: AppSizes.w16,
        vertical: AppSizes.h16,
      ),
      sliver: Consumer<HomeController>(
        builder: (context, p, child) {
          switch (p.topHeadlinesStatus) {
            case RequestStatusEnum.loading:
              return THSliverSkeletonizer();
            case RequestStatusEnum.loaded:
              return SliverList.separated(
                itemCount: p.topHeadlines.take(10).length,
                separatorBuilder: (context, index) => Gap(AppSizes.h12),
                itemBuilder: (context, index) {
                  final ArticleModel article = p.topHeadlines[index];
                  return GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => NewsDetailsScreen(article: article),
                      ),
                    ),
                    child: THItem(article: article),
                  );
                },
              );
            case RequestStatusEnum.error:
              return Center(child: Text("Error"));
          }
        },
      ),
    );
  }
}
