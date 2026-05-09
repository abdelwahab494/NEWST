import 'package:newst/imports.dart';

class ProfileInfoBottomSheet extends StatefulWidget {
  const ProfileInfoBottomSheet({super.key, required this.user});
  final UserEntity user;

  @override
  State<ProfileInfoBottomSheet> createState() => _ProfileInfoBottomSheetState();
}

class _ProfileInfoBottomSheetState extends State<ProfileInfoBottomSheet>
    with FormHelperMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameC.text = widget.user.name;
    emailC.text = widget.user.email;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.6,
        ),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.bg1,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppSizes.r20),
            topRight: Radius.circular(AppSizes.r20),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: AppSizes.w60,
              height: AppSizes.h5,
              margin: EdgeInsets.symmetric(
                horizontal: AppSizes.w16,
                vertical: AppSizes.h8,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSizes.r1000),
                color: AppColors.border,
              ),
            ),
            Gap(AppSizes.h16),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.w16,
                  vertical: AppSizes.h8,
                ),
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextField(
                          controller: nameC,
                          validator: (value) => nameValidator(value),
                          hint: "Enter your name",
                          title: "Name",
                        ),
                        Gap(AppSizes.h16),
                        CustomTextField(
                          controller: emailC,
                          validator: (value) => emailValidator(value),
                          hint: "Enter your email",
                          title: "Email",
                          readOnly: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            BlocListener<ProfileCubit, ProfileState>(
              listener: (context, state) {
                if (state is ProfileSuccess) {
                  context.showSuccess(state.message);
                  Navigator.of(context).pop();
                }
                if (state is ProfileError) {
                  context.showError(state.message);
                  Navigator.of(context).pop();
                }
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.w16,
                  vertical: AppSizes.h8,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate() &&
                          nameC.text.trim() != widget.user.name) {
                        context.read<ProfileCubit>().saveUserData(
                          SaveProfileUserParams(
                            user: widget.user.copyWith(
                              name: nameC.text.trim(),
                              email: emailC.text.trim(),
                            ),
                          ),
                        );
                      }
                    },
                    child: Text("Save Changes"),
                  ),
                ),
              ),
            ),
            Gap(AppSizes.h20),
          ],
        ),
      ),
    );
  }
}
