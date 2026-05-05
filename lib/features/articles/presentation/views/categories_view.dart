import 'package:newst/imports.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        color: Theme.of(context).primaryColor,
        onRefresh: () async {
          context.read<NewsCubit>().getNews();
        },
        child: CustomScrollView(
          slivers: [
            NormalSliverAppbar(title: "Categories"),
            SliverGap(AppSizes.h20),
            THCategoriesListView(showTitle: false),
            THSection(),
          ],
        ),
      ),
    );
  }
}
