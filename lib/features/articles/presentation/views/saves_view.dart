import 'package:newst/imports.dart';

class SavesView extends StatelessWidget {
  const SavesView({super.key});

  Future<void> _navigate(BuildContext context, Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    if (context.mounted) {
      context.read<NewsCubit>().getNews();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          NormalSliverAppbar(title: "Saved News", isLeading: false),
          SliverGap(AppSizes.h8),
          SliverPadding(
            padding: EdgeInsets.symmetric(
              vertical: AppSizes.h8,
              horizontal: AppSizes.w16,
            ),
            sliver: BlocBuilder<NewsCubit, NewsState>(
              builder: (context, state) {
                if (state is NewsError) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Text(
                        state.message ?? "",
                        style: AppFonts.time16bold(context),
                      ),
                    ),
                  );
                }
                if (state is NewsLoaded) {
                  if (state.savedArticlesList.isEmpty) {
                    return SliverFillRemaining(
                      child: Center(
                        child: Text(
                          "No Saved News Yet.",
                          style: AppFonts.time16bold(context),
                        ),
                      ),
                    );
                  }
                  return SliverList.separated(
                    itemCount: state.savedArticlesList.length,
                    separatorBuilder: (context, index) => Gap(AppSizes.h16),
                    itemBuilder: (context, index) {
                      final ArticleEntity article =
                          state.savedArticlesList[index];
                      final bool isSaved = state.isSaved(article);
                      return InkWell(
                        onTap: () =>
                            _navigate(context, DetailsPage(article: article)),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(
                                AppSizes.r4,
                              ),
                              child: CustomCachedNetworkImage(
                                imageUrl: article.urlToImage,
                              ),
                            ),
                            Gap(AppSizes.h12),
                            Text(
                              article.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppFonts.time12regular(context).copyWith(
                                fontSize: AppSizes.sp16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text,
                              ),
                            ),
                            Gap(AppSizes.h8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  flex: 2,
                                  child: Text(
                                    article.author,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppFonts.time12regular(
                                      context,
                                    ).copyWith(color: AppColors.text1),
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    article.publishedAt.formatDate(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppFonts.time12regular(context)
                                        .copyWith(
                                          fontSize: AppSizes.sp10,
                                          color: AppColors.text1,
                                        ),
                                  ),
                                ),
                                Flexible(
                                  child: GestureDetector(
                                    onTap: () => context
                                        .read<NewsCubit>()
                                        .toggleSave(article),
                                    child: Icon(
                                      isSaved
                                          ? Icons.bookmark
                                          : Icons.bookmark_outline,
                                      color: isSaved
                                          ? Theme.of(context).primaryColor
                                          : AppColors.text2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
                return SliverToBoxAdapter();
              },
            ),
          ),
        ],
      ),
    );
  }
}
