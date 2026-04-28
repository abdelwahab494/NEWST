import 'package:newst/imports.dart';

class ProfileActions extends StatefulWidget {
  const ProfileActions({super.key});

  @override
  State<ProfileActions> createState() => _ProfileActionsState();
}

class _ProfileActionsState extends State<ProfileActions> {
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
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) {
                    return ProfileInfoBottomSheet();
                  },
                );
              },
            ),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            ProfileRow(svgPicture: AppAssets.iconsLanguage, title: "Language"),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            Selector<ProfileController, Country?>(
              selector: (context, p) => p.country,
              builder: (context, country, _) {
                return ProfileRow(
                  svgPicture: AppAssets.iconsCountry,
                  title: country != null ? country.name : "Country",
                  onTap: () {
                    showCountryPicker(
                      context: context,
                      onSelect: (value) => context
                          .read<ProfileController>()
                          .selectCountry(value),
                    );
                  },
                );
              },
            ),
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
