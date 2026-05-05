import 'package:newst/imports.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EverythingView extends StatelessWidget {
  const EverythingView({super.key});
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
          NormalSliverAppbar(title: "Trending News"),
          SliverGap(AppSizes.h16),
          SliverPadding(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: AppSizes.w16,
              vertical: AppSizes.h16,
            ),
            sliver: BlocBuilder<NewsCubit, NewsState>(
              builder: (context, state) {
                if (state is NewsLoading) {
                  return SliverSkeletonizer(
                    child: SliverList.separated(
                      itemCount: 5,
                      separatorBuilder: (context, index) => Gap(AppSizes.h12),
                      itemBuilder: (context, index) {
                        return THItem.skeleton();
                      },
                    ),
                  );
                }
                if (state is NewsError) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Text(
                        state.message ?? "Failed to load news!",
                        style: AppFonts.time16bold(context),
                      ),
                    ),
                  );
                }
                if (state is NewsLoaded) {
                  return SliverList.separated(
                    itemCount: state.everythingList.length,
                    separatorBuilder: (context, index) => Gap(AppSizes.h12),
                    itemBuilder: (context, index) {
                      final ArticleEntity article = state.everythingList[index];
                      return GestureDetector(
                        onTap: () =>
                            _navigate(context, DetailsPage(article: article)),
                        child: THItem(
                          article: article,
                          isSaved: state.isSaved(article),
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
