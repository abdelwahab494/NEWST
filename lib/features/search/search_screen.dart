import 'package:newst/features/search/controllers/search_f_controller.dart';
import 'package:newst/imports.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with FormHelperMixin {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SearchFController(NewsRepoImp(ApiServiceImp())),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: CustomScrollView(
            slivers: <Widget>[
              NormalSliverAppbar(title: "Search", isLeading: false),
              Consumer<SearchFController>(
                builder: (context, p, child) {
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.w16,
                      vertical: AppSizes.h16,
                    ),
                    sliver: SliverMainAxisGroup(
                      slivers: [
                        SliverToBoxAdapter(
                          child: TextField(
                            controller: searchC,
                            onChanged: (value) async {
                              p.getEverything(searchC.text.trim());
                            },
                            decoration: InputDecoration(
                              hintText: "Search ..",
                              suffixIcon: Icon(
                                Icons.search,
                                size: AppSizes.r30,
                                color: AppColors.tertiaryText,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: AppColors.border),
                                borderRadius: BorderRadius.circular(
                                  AppSizes.r4,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SliverGap(AppSizes.h20),
                        SliverList.separated(
                          itemCount: p.everything.take(10).length,
                          separatorBuilder: (context, index) => Divider(),
                          itemBuilder: (context, index) {
                            final ArticleModel article = p.everything[index];
                            return ListTile(
                              leading: Icon(
                                Icons.search,
                                size: AppSizes.r20,
                                color: AppColors.text5,
                              ),
                              title: Text(
                                article.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.time14regular(
                                  context,
                                ).copyWith(fontSize: AppSizes.sp12),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
