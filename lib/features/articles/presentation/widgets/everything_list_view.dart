import 'package:newst/features/articles/presentation/widgets/everything_item.dart';
import 'package:newst/imports.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EverythingListView extends StatelessWidget {
  const EverythingListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsCubit, NewsState>(
      builder: (context, state) {
        if (state is NewsLoading) {
          return Skeletonizer(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
              separatorBuilder: (context, index) => Gap(AppSizes.h10),
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return EverythingItem.skeleton();
              },
            ),
          );
        }
        if (state is NewsError) {
          return Center(
            child: Text(
              state.message ?? "",
              style: AppFonts.time16bold(context),
            ),
          );
        }
        if (state is NewsLoaded) {
          return ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
            separatorBuilder: (context, index) => Gap(AppSizes.h10),
            scrollDirection: Axis.horizontal,
            itemCount: state.everythingList.take(10).length,
            itemBuilder: (context, index) {
              final ArticleEntity article = state.everythingList[index];
              return EverythingItem(article: article);
            },
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}
