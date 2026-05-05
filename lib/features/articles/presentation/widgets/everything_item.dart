import 'package:newst/imports.dart';

class EverythingItem extends StatelessWidget {
  const EverythingItem({super.key, required this.article});
  final ArticleEntity article;

  EverythingItem.skeleton({super.key})
    : article = ArticleEntity(
        source: SourceEntity(id: "sdafsadfs", name: "asdfsadfsad"),
        author: "author",
        title: "titletitletitle",
        description: "descriptiondescriptiondescription",
        url: "",
        urlToImage: "",
        publishedAt: DateTime.now(),
        content: "content",
      );

  Future<void> _navigate(BuildContext context, Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    if (context.mounted) {
      context.read<NewsCubit>().getNews();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (article.author == "auther") return;
        _navigate(context, DetailsPage(article: article));
      },
      child: Container(
        width: AppSizes.w205,
        height: AppSizes.h110,
        decoration: BoxDecoration(
          border: Border.all(width: AppSizes.w1, color: AppColors.bg2),
          borderRadius: BorderRadius.circular(AppSizes.r8),
          color: AppColors.text1,
        ),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(AppSizes.r8),
          child: Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Positioned.fill(
                child: CustomCachedNetworkImage(imageUrl: article.urlToImage),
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
  }
}
