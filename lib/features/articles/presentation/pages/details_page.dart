import 'package:newst/imports.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, required this.article});
  final ArticleEntity article;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NewsCubit>(),
      child: DetailsView(article: article),
    );
  }
}
