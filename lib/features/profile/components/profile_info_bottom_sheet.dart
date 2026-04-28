import 'package:newst/imports.dart';

class ProfileInfoBottomSheet extends StatefulWidget {
  const ProfileInfoBottomSheet({super.key});

  @override
  State<ProfileInfoBottomSheet> createState() => _ProfileInfoBottomSheetState();
}

class _ProfileInfoBottomSheetState extends State<ProfileInfoBottomSheet>
    with FormHelperMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(
      builder: (context, p, child) {
        final TextEditingController nameC = TextEditingController(text: p.name);
        final TextEditingController emailC = TextEditingController(
          text: p.email,
        );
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
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.w16,
                    vertical: AppSizes.h8,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        final navigator = Navigator.of(context);
                        if (_formKey.currentState!.validate() &&
                            nameC.text.trim() != p.name &&
                            emailC.text.trim() != p.email) {
                          p.name = nameC.text.trim();
                          p.email = emailC.text.trim();
                          await AuthHelper.setUserName(nameC.text.trim());
                          await AuthHelper.setUserEmail(emailC.text.trim());
                        }
                        navigator.pop();
                      },
                      child: Text("Save Changes"),
                    ),
                  ),
                ),
                Gap(AppSizes.h20),
              ],
            ),
          ),
        );
      },
    );
  }
}
