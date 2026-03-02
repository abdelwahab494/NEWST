import 'package:newst/imports.dart';

class THItem extends StatelessWidget {
  const THItem({super.key, required this.article});
  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: 8,
        children: [
          SizedBox(
            width: AppSizes.w142,
            height:AppSizes.h85,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.r4),
              child: CustomCachedNetworkImage(imageUrl: article.urlToImage),
            ),
          ),
          Expanded(
            child: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    article.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.time16regular(
                      context,
                    ).copyWith(fontSize: AppSizes.sp14, fontWeight: FontWeight.w600),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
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
                          style: AppFonts.time12regular(
                            context,
                          ).copyWith(fontSize: AppSizes.sp10, color: AppColors.text1),
                        ),
                      ),
                      Flexible(
                        child: ChangeNotifierProvider(
                          create: (_) => BookmarkController(),
                          builder: (context, child) {
                            return Consumer<BookmarkController>(
                              builder: (context, value, child) {
                                return GestureDetector(
                                  onTap: () => value.addBookmark(article),
                                  child: Icon(
                                    value.isMarked(article)
                                        ? Icons.bookmark
                                        : Icons.bookmark_outline,
                                    color: value.isMarked(article)
                                        ? Theme.of(context).primaryColor
                                        : AppColors.text2,
                                  ),
                                );
                              },
                            );
                          },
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
  }
}
