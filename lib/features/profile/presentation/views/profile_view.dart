import 'dart:io';
import 'package:newst/imports.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          NormalSliverAppbar(title: "Profile", isLeading: false),
          SliverGap(AppSizes.h20),
          BlocConsumer<ProfileCubit, ProfileState>(
            listener: (context, state) {
              if (state is ProfileSuccess) {
                context.showSuccess(state.message);
                if (state.message.toLowerCase().contains("out")) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
                  );
                }
              }
              if (state is ProfileError) {
                context.showError(state.message);
              }
            },
            buildWhen: (previous, current) => current is ProfileLoaded,
            builder: (context, state) {
              if (state is ProfileLoaded) {
                final UserEntity user = state.currentUser;
                return SliverMainAxisGroup(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              GestureDetector(
                                onLongPress: () {
                                  if (user.imagePath != null) {
                                    showDialog(
                                      context: context,
                                      builder: (context) => Dialog(
                                        child: Image.file(
                                          File(user.imagePath!),
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: AvatarGlow(
                                  glowRadiusFactor: 0.2,
                                  glowColor: Theme.of(context).primaryColor,
                                  startDelay: const Duration(seconds: 1),
                                  child: CircleAvatar(
                                    radius: AppSizes.r50,
                                    backgroundImage: user.imagePath == null
                                        ? const AssetImage(
                                            AppAssets.homeProfile,
                                          )
                                        : FileImage(File(user.imagePath!)),
                                    backgroundColor: Colors.transparent,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: -AppSizes.h12,
                                right: -AppSizes.w10,
                                child: IconButton(
                                  onPressed: () async {
                                    final ProfileCubit cubit = context
                                        .read<ProfileCubit>();
                                    final ImageActionsEnum? result =
                                        await showDialog<ImageActionsEnum?>(
                                          context: context,
                                          builder: (context) =>
                                              ImageActionsDialog(
                                                showDelete:
                                                    user.imagePath != null,
                                              ),
                                        );
                                    if (result != null) {
                                      cubit.changeAvatar(
                                        SaveProfileUserParams(
                                          action: result,
                                          user: user,
                                        ),
                                      );
                                    }
                                  },
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.bg2,
                                    foregroundColor: AppColors.text2,
                                    side: BorderSide(color: AppColors.border),
                                    iconSize: AppSizes.w20,
                                  ),
                                  icon: const Icon(Icons.camera_alt_outlined),
                                ),
                              ),
                            ],
                          ),
                          Gap(AppSizes.h16),
                          Text(
                            user.name,
                            style: AppFonts.time16regular(context),
                          ),
                        ],
                      ),
                    ),
                    SliverGap(AppSizes.h25),
                    ProfileActions(user: user),
                  ],
                );
              }
              return SliverToBoxAdapter();
            },
          ),
        ],
      ),
    );
  }
}
