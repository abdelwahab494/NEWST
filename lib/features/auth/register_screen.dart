import 'package:newst/core/shared/validators.dart';
import 'package:newst/imports.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailC = TextEditingController();
  final TextEditingController _passwordC = TextEditingController();
  final TextEditingController _confirmPasswordC = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _emailC.dispose();
    _passwordC.dispose();
    _confirmPasswordC.dispose();
  }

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
                image: AssetImage(AppImages.background),
                fit: BoxFit.fill,
              ),
            ),
            child: Form(
              key: _formKey,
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
                    child: Image.asset(AppImages.logo),
                  ),
                  Text("Welcome to Newst", style: AppFonts.time20bold(context)),
                  Gap(AppSizes.h16),
                  CustomTextField(
                    controller: _emailC,
                    validator: (value) => Validators.emailValidator(value),
                    hint: "Enter your email",
                    title: "Email",
                  ),
                  Gap(AppSizes.h12),
                  CustomTextField(
                    controller: _passwordC,
                    validator: (value) => Validators.passwordValidator(value),
                    hint: "Enter your password",
                    title: "Password",
                    fieldType: FieldTypeEnum.password,
                  ),
                  Gap(AppSizes.h12),
                  CustomTextField(
                    controller: _confirmPasswordC,
                    validator: (value) => Validators.confirmPasswordValidator(
                      value,
                      password: _passwordC.text.trim(),
                      confirmPassword: _confirmPasswordC.text.trim(),
                    ),
                    hint: "Confirm your password",
                    title: "Confirm Password",
                    fieldType: FieldTypeEnum.password,
                  ),
                  Gap(AppSizes.h20),
                  FilledButton(
                    onPressed: () => context.read<AuthController>().signUp(
                      context: context,
                      formKey: _formKey,
                      email: _emailC.text.trim(),
                      password: _passwordC.text.trim(),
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
