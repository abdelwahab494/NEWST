import 'package:newst/imports.dart';

class THCategoriesListView extends StatelessWidget {
  const THCategoriesListView({super.key, this.showTitle = true});
  final bool showTitle;

  Future<void> _navigate(BuildContext context, Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    if (context.mounted) {
      context.read<NewsCubit>().getNews();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state is! NewsLoaded) return SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showTitle)
                ViewAllRow(
                  title: "Categories",
                  onTap: () => _navigate(context, CategoriesPage()),
                ),
              SizedBox(
                height: AppSizes.h30,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.categories.length,
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
                  separatorBuilder: (BuildContext context, int index) =>
                      Gap(AppSizes.h12),
                  itemBuilder: (BuildContext context, int index) {
                    final String category = state.categories[index];
                    final bool isSelected = state.selectedCategory == category;
                    return GestureDetector(
                      onTap: () =>
                          context.read<NewsCubit>().selectCategory(category),
                      child: IntrinsicWidth(
                        child: Column(
                          spacing: AppSizes.h4,
                          children: [
                            Text(
                              category[0].toUpperCase() + category.substring(1),
                              style: AppFonts.time16regular(context).copyWith(
                                color: isSelected
                                    ? Theme.of(context).primaryColor
                                    : null,
                                fontSize: AppSizes.sp14,
                              ),
                            ),
                            if (isSelected)
                              Container(
                                height: AppSizes.h2,
                                color: Theme.of(context).primaryColor,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
