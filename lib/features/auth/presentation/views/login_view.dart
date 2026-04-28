import 'package:newst/imports.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> with FormHelperMixin {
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
                                context.read<AuthCubit>().login(
                                  email: emailC.text.trim(),
                                  password: passwordC.text.trim(),
                                );
                              },
                        child: Text("Sign In"),
                      );
                    },
                  ),
                  Gap(24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t have an account ?",
                        style: AppFonts.time14regular(context),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (c) => SignUpPage()),
                          );
                        },
                        child: Text("Sign Up"),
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
