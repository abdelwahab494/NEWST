import 'package:newst/imports.dart';

class HomeSliverAppbar extends StatelessWidget {
  const HomeSliverAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.bg1,
      elevation: 0,
      scrolledUnderElevation: 0,
      clipBehavior: Clip.none,
      pinned: true,
      floating: true,
      snap: true,
      expandedHeight: AppSizes.h310,
      collapsedHeight: AppSizes.h160,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          height: AppSizes.h250,
          color: AppColors.bg1,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(AppAssets.homeAppbarBg),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Gap(AppSizes.h50),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSizes.w120),
                    child: Image.asset(AppAssets.splashLogo),
                  ),
                  ViewAllRow(
                    title: "Trending News",
                    titleColor: AppColors.text4,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => EverythingPage())),
                  ),
                ],
              ),
            ],
          ),
        ),
        expandedTitleScale: 1.2,
        titlePadding: EdgeInsets.only(bottom: AppSizes.h10),
        title: SizedBox(height: AppSizes.h140, child: EverythingListView()),
      ),
    );
  }
}
