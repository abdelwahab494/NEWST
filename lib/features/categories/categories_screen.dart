import 'package:newst/core/shared/normal_sliver_appbar.dart';
import 'package:newst/imports.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        color: Theme.of(context).primaryColor,
        onRefresh: () async {
          final HomeController controller = context.read<HomeController>();
          await Future.wait([
            controller.getEverything(),
            controller.getTopHeadlines(),
          ]);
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
