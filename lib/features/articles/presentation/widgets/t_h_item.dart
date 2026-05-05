import 'package:newst/imports.dart';

class THItem extends StatelessWidget {
  const THItem({super.key, required this.article, required this.isSaved});
  final ArticleEntity article;
  final bool isSaved;

  THItem.skeleton({super.key})
    : article = ArticleEntity(
        source: SourceEntity(id: "sdafsadfs", name: "asdfsadfsad"),
        author: "author",
        title: "titletitletitle",
        description: "descriptiondescriptiondescription",
        url: "",
        urlToImage: "",
        publishedAt: DateTime.now(),
        content: "content",
      ),
      isSaved = false;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: 8,
        children: [
          SizedBox(
            width: AppSizes.w142,
            height: AppSizes.h85,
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
                    style: AppFonts.time16regular(context).copyWith(
                      fontSize: AppSizes.sp14,
                      fontWeight: FontWeight.w600,
                    ),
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
                          style: AppFonts.time12regular(context).copyWith(
                            fontSize: AppSizes.sp10,
                            color: AppColors.text1,
                          ),
                        ),
                      ),
                      Flexible(
                        child: GestureDetector(
                          onTap: () =>
                              context.read<NewsCubit>().toggleSave(article),
                          child: Icon(
                            isSaved ? Icons.bookmark : Icons.bookmark_outline,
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
            ),
          ),
        ],
      ),
    );
  }
}
