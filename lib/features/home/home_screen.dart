import 'package:newst/imports.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (BuildContext context) => HomeController(),
      builder: (context, child) {
        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () => context.read<HomeController>().getEverything(),
            child: CustomScrollView(
              slivers: <Widget>[
                Consumer<HomeController>(
                  builder:
                      (BuildContext context, HomeController p, Widget? child) {
                        return SliverList.separated(
                          itemCount: p.everything.length,
                          itemBuilder: (context, index) {
                            final ArticleModel article = p.everything[index];
                            return Skeletonizer(
                              enabled: p.isLoading,
                              child: ListTile(
                                title: Text(article.title),
                                subtitle: Text(article.description),
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: SizedBox(
                                    width: 90,
                                    height: 90,
                                    child: Image.network(
                                      article.urlToImage,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Image.asset(
                                          'assets/onboarding/onboarding 1.png',
                                          fit: BoxFit.cover,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => Gap(10),
                        );
                      },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
