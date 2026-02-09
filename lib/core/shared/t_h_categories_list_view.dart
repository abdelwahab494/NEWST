import 'package:newst/imports.dart';

class THCategoriesListView extends StatelessWidget {
  const THCategoriesListView({super.key, this.showTitle = true});
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Consumer<HomeController>(
        builder: (context, p, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showTitle)
                ViewAllRow(
                  title: "Categories",
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ChangeNotifierProvider.value(
                        value: p,
                        child: CategoriesScreen(),
                      ),
                    ),
                  ),
                ),
              SizedBox(
                height: 30.h  ,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: p.categories.length,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  separatorBuilder: (BuildContext context, int index) =>
                      Gap(12),
                  itemBuilder: (BuildContext context, int index) {
                    final String category = p.categories[index];
                    final bool isSelected = p.selectedCategory == category;
                    return GestureDetector(
                      onTap: () => p.selectedCategory = category,
                      child: IntrinsicWidth(
                        child: Column(
                          spacing: 4,
                          children: [
                            Text(
                              category[0].toUpperCase() + category.substring(1),
                              style: AppFonts.time16regular(context).copyWith(
                                color: isSelected
                                    ? Theme.of(context).primaryColor
                                    : null,
                                fontSize: 14.sp,
                              ),
                            ),
                            if (isSelected)
                              Container(
                                height: 2.h,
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
