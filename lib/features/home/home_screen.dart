import 'package:newst/imports.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (BuildContext context) => HomeController(),
      builder: (context, child) {
        return Scaffold(
          body: RefreshIndicator(
            color: Theme.of(context).primaryColor,
            onRefresh: () => context.read<HomeController>().getEverything(),
            child: CustomScrollView(
              slivers: <Widget>[
                HomeSliverAppbar(),
                SliverToBoxAdapter(
                  child: ViewAllRow(title: "Categories", onTap: () {}),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
