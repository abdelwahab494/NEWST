import 'package:newst/core/services/url_service.dart';
import 'package:newst/imports.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key, required this.article});
  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          NormalSliverAppbar(title: "News Details"),
          SliverGap(AppSizes.h20),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
            sliver: SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(AppSizes.r4),
                    child: CustomCachedNetworkImage(
                      imageUrl: article.urlToImage,
                    ),
                  ),
                ),
                SliverGap(AppSizes.h12),
                SliverToBoxAdapter(
                  child: Text(
                    article.title,
                    style: AppFonts.time20bold(
                      context,
                    ).copyWith(letterSpacing: 0.5, fontWeight: FontWeight.w700),
                  ),
                ),
                SliverGap(AppSizes.h10),
                SliverToBoxAdapter(
                  child: Row(
                    children: [
                      Text(
                        article.author,
                        style: AppFonts.time14regular(context),
                      ),
                      Gap(AppSizes.w12),
                      Text(
                        article.publishedAt.formatDate(),
                        style: AppFonts.time12regular(
                          context,
                        ).copyWith(color: AppColors.text2),
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.bookmark_border_rounded),
                      ),
                    ],
                  ),
                ),
                SliverGap(AppSizes.h12),
                SliverToBoxAdapter(
                  child: Text(
                    article.content,
                    style: AppFonts.time16regular(
                      context,
                    ).copyWith(color: AppColors.text2),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(
          AppSizes.w16,
          AppSizes.h5,
          AppSizes.w16,
          AppSizes.h25,
        ),
        child: FilledButton(
          onPressed: () => UrlService.open(article.url),
          child: Text("Read Full Article"),
        ),
      ),
    );
  }
}
