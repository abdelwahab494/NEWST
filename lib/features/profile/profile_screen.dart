import 'dart:io';
import 'package:newst/imports.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          NormalSliverAppbar(title: "Profile", isLeading: false),
          SliverGap(AppSizes.h20),
          SliverToBoxAdapter(
            child: Consumer<ProfileController>(
              builder: (context, p, child) {
                return Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        GestureDetector(
                          onLongPress: () {
                            if (p.image != null) {
                              showDialog(
                                context: context,
                                builder: (context) =>
                                    Dialog(child: Image.file(File(p.image!))),
                              );
                            }
                          },
                          child: AvatarGlow(
                            glowRadiusFactor: 0.2,
                            glowColor: Theme.of(context).primaryColor,
                            startDelay: const Duration(seconds: 1),
                            child: CircleAvatar(
                              radius: AppSizes.r50,
                              backgroundImage: p.image == null
                                  ? const AssetImage(AppAssets.homeProfile)
                                  : FileImage(File(p.image!)),
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -AppSizes.h12,
                          right: -AppSizes.w10,
                          child: IconButton(
                            onPressed: () => p.selectImageActions(context),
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
                    Text(p.name, style: AppFonts.time16regular(context)),
                  ],
                );
              },
            ),
          ),
          SliverGap(AppSizes.h25),
          ProfileActions(),
        ],
      ),
    );
  }
}
