import 'package:newst/imports.dart';

class EverythingPage extends StatelessWidget {
  const EverythingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NewsCubit>()..getNews(),
      child: EverythingView(),
    );
  }
}
