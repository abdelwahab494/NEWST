import 'package:newst/imports.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with ValidationMixin, FormHelperMixin {
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            width: size.width,
            height: size.height,
            padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.onboardingBackground),
                fit: BoxFit.fill,
              ),
            ),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSizes.w40,
                      AppSizes.h0,
                      AppSizes.w40,
                      AppSizes.h24,
                    ),
                    child: Image.asset(AppAssets.splashLogo),
                  ),
                  Text("Welcome to Newst", style: AppFonts.time20bold(context)),
                  Gap(AppSizes.h16),
                  CustomTextField(
                    controller: emailC,
                    validator: (value) => emailValidator(value),
                    hint: "Enter your email",
                    title: "Email",
                  ),
                  Gap(AppSizes.h12),
                  CustomTextField(
                    controller: passwordC,
                    validator: (value) => passwordValidator(value),
                    hint: "Enter your password",
                    title: "Password",
                    fieldType: FieldTypeEnum.password,
                  ),
                  Gap(AppSizes.h12),
                  CustomTextField(
                    controller: confirmPasswordC,
                    validator: (value) => confirmPasswordValidator(
                      value,
                      password: passwordC.text.trim(),
                      confirmPassword: confirmPasswordC.text.trim(),
                    ),
                    hint: "Confirm your password",
                    title: "Confirm Password",
                    fieldType: FieldTypeEnum.password,
                  ),
                  Gap(AppSizes.h20),
                  FilledButton(
                    onPressed: () => context.read<AuthController>().signUp(
                      context: context,
                      formKey: formKey,
                      email: emailC.text.trim(),
                      password: passwordC.text.trim(),
                    ),
                    child: Text("Sign Up"),
                  ),
                  Gap(AppSizes.h24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Have an account ?",
                        style: AppFonts.time14regular(context),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text("Sign In"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
