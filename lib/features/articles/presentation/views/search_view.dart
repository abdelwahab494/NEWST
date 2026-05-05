import 'package:newst/imports.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> with FormHelperMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          NormalSliverAppbar(title: "Search", isLeading: false),
          SliverPadding(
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
                      context.read<NewsCubit>().searchEverything(
                        GetEverythingParams(query: searchC.text.trim()),
                      );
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
                        borderRadius: BorderRadius.circular(AppSizes.r4),
                      ),
                    ),
                  ),
                ),
                SliverGap(AppSizes.h20),
                BlocBuilder<NewsCubit, NewsState>(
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
                    if (state is! NewsLoaded) return SliverToBoxAdapter();
                    if (state.searchList == null) return SliverToBoxAdapter();
                    if (state.searchList!.isEmpty) {
                      return SliverFillRemaining(
                        child: Center(
                          child: Text(
                            "No News Founded!",
                            style: AppFonts.time16bold(context),
                          ),
                        ),
                      );
                    }
                    return SliverList.separated(
                      itemCount: state.searchList!.take(10).length,
                      separatorBuilder: (context, index) => Divider(),
                      itemBuilder: (context, index) {
                        final ArticleEntity article = state.searchList![index];
                        return ListTile(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => DetailsPage(article: article),
                            ),
                          ),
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
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
