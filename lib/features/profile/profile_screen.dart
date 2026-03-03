import 'dart:io';
import 'package:newst/features/profile/components/profile_actions.dart';
import 'package:newst/imports.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProfileController(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: <Widget>[
            NormalSliverAppbar(title: "Profile"),
            SliverGap(AppSizes.h20),
            SliverToBoxAdapter(
              child: Consumer<ProfileController>(
                builder: (context, controller, child) {
                  return Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          GestureDetector(
                            onLongPress: () {
                              if (controller.image != null) {
                                showDialog(
                                  context: context,
                                  builder: (context) => Dialog(
                                    child: Image.file(File(controller.image!)),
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
                                backgroundImage: controller.image == null
                                    ? const AssetImage(AppAssets.homeProfile)
                                    : FileImage(File(controller.image!)),
                                backgroundColor: Colors.transparent,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -AppSizes.h12,
                            right: -AppSizes.w10,
                            child: IconButton(
                              onPressed: () =>
                                  controller.selectImageActions(context),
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
                        AuthHelper.getUserEmail() ?? "XXXXXXXX",
                        style: AppFonts.time16regular(context),
                      ),
                    ],
                  );
                },
              ),
            ),
            SliverGap(AppSizes.h25),
            ProfileActions(),
          ],
        ),
      ),
    );
  }
}
