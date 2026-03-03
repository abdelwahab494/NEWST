import 'package:newst/imports.dart';

class ProfileActions extends StatelessWidget {
  const ProfileActions({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ProfileRow(
              svgPicture: AppAssets.iconsProfile,
              title: "Profile Info",
            ),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            ProfileRow(svgPicture: AppAssets.iconsLanguage, title: "Language"),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            ProfileRow(svgPicture: AppAssets.iconsCountry, title: "Country"),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            ProfileRow(
              svgPicture: AppAssets.iconsTerms,
              title: "Terms & Conditions",
            ),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            ProfileRow(
              svgPicture: AppAssets.iconsLogout,
              title: "Logout",
              isRed: true,
            ),
          ],
        ),
      ),
    );
  }
}
