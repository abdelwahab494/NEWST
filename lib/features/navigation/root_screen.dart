import 'package:newst/imports.dart';

class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RootController(),
      child: Consumer<RootController>(
        builder: (context, p, child) {
          return PopScope(
            canPop: false,
            child: Scaffold(
              body: p.currenScreen,
              bottomNavigationBar: BottomNavigationBar(
                onTap: (value) => p.currentIndex = value,
                currentIndex: p.currentIndex,
                items: [
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      AppAssets.iconsHome,
                      colorFilter: ColorFilter.mode(
                        p.isSelectedScreen(0)
                            ? AppColors.primary
                            : AppColors.text2,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: "Home",
                    tooltip: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      AppAssets.iconsSearch,
                      colorFilter: ColorFilter.mode(
                        p.isSelectedScreen(1)
                            ? AppColors.primary
                            : AppColors.text2,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: "Search",
                    tooltip: "Search",
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      AppAssets.iconsBookmark,
                      colorFilter: ColorFilter.mode(
                        p.isSelectedScreen(2)
                            ? AppColors.primary
                            : AppColors.text2,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: "Bookmark",
                    tooltip: "Bookmark",
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      AppAssets.iconsProfile,
                      colorFilter: ColorFilter.mode(
                        p.isSelectedScreen(3)
                            ? AppColors.primary
                            : AppColors.text2,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: "Profile",
                    tooltip: "Profile",
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
