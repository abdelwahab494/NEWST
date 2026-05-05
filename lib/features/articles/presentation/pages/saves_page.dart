import 'package:newst/imports.dart';

class SavesPage extends StatelessWidget {
  const SavesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NewsCubit>()..getNews(loadNews: false),
      child: SavesView(),
    );
  }
}
