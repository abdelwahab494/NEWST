import 'package:newst/imports.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (BuildContext context) =>
          HomeController(NewsRepoImpl(ApiServiceImp())),
      builder: (context, child) {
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
              slivers: <Widget>[
                HomeSliverAppbar(),
                THCategoriesListView(),
                THSection(),
              ],
            ),
          ),
        );
      },
    );
  }
}
