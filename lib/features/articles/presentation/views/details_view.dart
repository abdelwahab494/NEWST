import 'package:newst/imports.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key, required this.article});
  final ArticleEntity article;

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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          article.author,
                          style: AppFonts.time14regular(context),
                        ),
                      ),
                      Gap(AppSizes.w12),
                      Text(
                        article.publishedAt.formatDate(),
                        style: AppFonts.time12regular(
                          context,
                        ).copyWith(color: AppColors.text2),
                      ),
                      Gap(AppSizes.w12),
                      BlocBuilder<NewsCubit, NewsState>(
                        builder: (context, state) {
                          if (state is! NewsLoaded) {
                            return Icon(Icons.bookmark_border_rounded);
                          }

                          final isSaved = state.isSaved(article);

                          return IconButton(
                            onPressed: () {
                              context.read<NewsCubit>().toggleSave(article);
                            },
                            icon: Icon(
                              isSaved ? Icons.bookmark : Icons.bookmark_outline,
                              color: isSaved
                                  ? Theme.of(context).primaryColor
                                  : AppColors.text2,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SliverGap(AppSizes.h12),
                SliverToBoxAdapter(
                  child: Text(
                    article.content.removeHtmlTags,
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
          onPressed: () async {
            try {
              await UrlService.open(article.url);
            } catch (error) {
              if (!context.mounted) return;
              context.showError(error.toString());
            }
          },
          child: Text("Read Full Article"),
        ),
      ),
    );
  }
}
