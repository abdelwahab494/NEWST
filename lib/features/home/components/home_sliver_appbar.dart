import 'package:newst/imports.dart';

class HomeSliverAppbar extends StatelessWidget {
  const HomeSliverAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      scrolledUnderElevation: 0,
      clipBehavior: Clip.none,
      pinned: true,
      floating: true,
      snap: true,
      expandedHeight: 310.h,
      collapsedHeight: 160.h,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          height: 250.h,
          color: AppColors.bg1,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(AppImages.appbarBg),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Gap(50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 120),
                    child: Image.asset(AppImages.logo),
                  ),
                  ViewAllRow(
                    title: "Trending News",
                    titleColor: AppColors.text4,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        expandedTitleScale: 1.2,
        titlePadding: EdgeInsets.only(bottom: 10),
        title: SizedBox(height: 140.h, child: EverythingListView()),
      ),
    );
  }
}
