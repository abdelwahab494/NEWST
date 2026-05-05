import 'package:newst/imports.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        color: Theme.of(context).primaryColor,
        onRefresh: () async {
          context.read<NewsCubit>().getNews();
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
  }
}
