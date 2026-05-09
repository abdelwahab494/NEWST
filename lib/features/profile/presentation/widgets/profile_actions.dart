import 'package:newst/imports.dart';

class ProfileActions extends StatelessWidget {
  const ProfileActions({super.key, required this.user});
  final UserEntity user;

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
                  builder: (_) {
                    return BlocProvider.value(
                      value: context.read<ProfileCubit>(),
                      child: ProfileInfoBottomSheet(user: user),
                    );
                  },
                );
              },
            ),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppAssets.iconsLanguage,
                    colorFilter: ColorFilter.mode(
                      AppColors.text,
                      BlendMode.srcIn,
                    ),
                  ),
                  Gap(AppSizes.w16),
                  Expanded(
                    child: Text(
                      user.countryCode == null
                          ? "Language"
                          : "Language: ${user.countryCode!.getLanguageCodeFromCountry.toUpperCase()}",
                      style: AppFonts.time16regular(
                        context,
                      ).copyWith(color: AppColors.text),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, color: AppColors.text),
                ],
              ),
            ),
            Gap(AppSizes.h10),
            const Divider(),
            Gap(AppSizes.h10),
            GestureDetector(
              onTap: () {
                showCountryPicker(
                  context: context,
                  onSelect: (value) {
                    context.read<ProfileCubit>().saveUserData(
                      SaveProfileUserParams(
                        user: user.copyWith(
                          countryName: value.name,
                          countryCode: value.countryCode,
                        ),
                      ),
                    );
                  },
                );
              },
              child: Row(
                children: [
                  user.countryCode == null
                      ? SvgPicture.asset(
                          AppAssets.iconsCountry,
                          colorFilter: ColorFilter.mode(
                            AppColors.text,
                            BlendMode.srcIn,
                          ),
                        )
                      : CountryFlag.fromCountryCode(
                          user.countryCode!,
                          theme: ImageTheme(width: 25, height: 20),
                        ),
                  Gap(AppSizes.w16),
                  Expanded(
                    child: Text(
                      user.countryName ?? "Country",
                      style: AppFonts.time16regular(
                        context,
                      ).copyWith(color: AppColors.text),
                    ),
                  ),

                  Icon(Icons.arrow_forward_ios_rounded, color: AppColors.text),
                ],
              ),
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
              onTap: () => context.read<ProfileCubit>().logOut(),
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
