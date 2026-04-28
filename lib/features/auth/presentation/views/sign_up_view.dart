import 'package:newst/imports.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> with FormHelperMixin {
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
                    controller: nameC,
                    validator: (value) => nameValidator(value),
                    hint: "Enter your name",
                    title: "Full Name",
                  ),
                  Gap(AppSizes.h12),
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
                  BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is AuthSuccess) {
                        context.showSuccess(state.message);
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => RootScreen()),
                          (route) => false,
                        );
                      }
                      if (state is AuthError && state.message != null) {
                        context.showError(state.message!);
                      }
                    },
                    builder: (context, state) {
                      return FilledButton(
                        onPressed: state is AuthLoading
                            ? null
                            : () {
                                if (!formKey.currentState!.validate()) return;
                                context.read<AuthCubit>().signUp(
                                  name: nameC.text.trim(),
                                  email: emailC.text.trim(),
                                  password: passwordC.text.trim(),
                                );
                              },
                        child: Text("Sign Up"),
                      );
                    },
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
