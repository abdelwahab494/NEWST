import 'package:newst/imports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailC = TextEditingController();
  final TextEditingController _passwordC = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _emailC.dispose();
    _passwordC.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return ChangeNotifierProvider<AuthController>(
      create: (context) => AuthController(),
      builder: (context, child) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            body: SingleChildScrollView(
              child: Container(
                width: size.width,
                height: size.height,
                padding: EdgeInsets.symmetric(horizontal: 16),
                // decoration: BoxDecoration(
                //   image: DecorationImage(
                //     image: AssetImage(AppImages.background),
                //     fit: BoxFit.fill,
                //   ),
                // ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Padding(
                      //   padding: const EdgeInsets.fromLTRB(40, 0, 40, 24),
                      //   child: Image.asset(AppImages.logo),
                      // ),
                      // Text(
                      //   "Welcome to Newst",
                      //   style: AppFonts.time20bold(context),
                      // ),
                      // Gap(16),
                      CustomTextField(
                        controller: _emailC,
                        validator: (value) => context
                            .read<AuthController>()
                            .emailValidator(value),
                        hint: "Enter your email",
                        title: "Email",
                      ),
                      Gap(12),
                      CustomTextField(
                        controller: _passwordC,
                        validator: (value) => context
                            .read<AuthController>()
                            .passwordValidator(value),
                        hint: "Enter your password",
                        title: "Password",
                        fieldType: FieldTypeEnum.password,
                      ),
                      Gap(20),
                      FilledButton(
                        onPressed: () => context.read<AuthController>().signIn(
                          context: context,
                          formKey: _formKey,
                          email: _emailC.text.trim(),
                          password: _passwordC.text.trim(),
                        ),
                        child: Text("Sign In"),
                      ),
                      // Gap(24),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: [
                      //     Text(
                      //       "Don’t have an account ?",
                      //       style: AppFonts.time14regular(context),
                      //     ),
                      //     TextButton(
                      //       onPressed: () {
                      //         Navigator.of(context).push(
                      //           MaterialPageRoute(
                      //             builder: (c) => ChangeNotifierProvider.value(
                      //               value: AuthController(),
                      //               child: RegisterScreen(),
                      //             ),
                      //           ),
                      //         );
                      //       },
                      //       child: Text("Sign Up"),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
