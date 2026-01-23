import 'package:newst/features/auth/components/custom_text_field.dart';
import 'package:newst/imports.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/onboarding/background.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(40, 0, 40, 24),
                    child: Image.asset("assets/splash/logo.png"),
                  ),
                  Text("Welcome to Newst", style: AppFonts.time20bold(context)),
                  Gap(16),
                  CustomTextField(
                    controller: TextEditingController(),
                    validator: (value) {},
                    hint: "Enter your email",
                    title: "Email",
                  ),
                  Gap(12),
                  CustomTextField(
                    controller: TextEditingController(),
                    validator: (value) {},
                    hint: "Enter your password",
                    title: "Password",
                    fieldType: FieldTypeEnum.password,
                  ),
                  Gap(20),
                  FilledButton(onPressed: () {}, child: Text("Sign In")),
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
                            MaterialPageRoute(builder: (c) => RegisterScreen()),
                          );
                        },
                        child: Text("Sign Up"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
