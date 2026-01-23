import 'package:newst/imports.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
                  Text("Email", style: AppFonts.time16regular(context)),
                  Gap(8),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                    ),
                  ),
                  Gap(12),
                  Text("Password", style: AppFonts.time16regular(context)),
                  Gap(8),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter your password",
                    ),
                  ),
                  Gap(12),
                  Text(
                    "Confirm Password",
                    style: AppFonts.time16regular(context),
                  ),
                  Gap(8),
                  TextFormField(
                    cursorColor: AppColors.primary,
                    decoration: InputDecoration(
                      hintText: "Confirm your password",
                    ),
                  ),
                  Gap(20),
                  FilledButton(onPressed: () {}, child: Text("Sign Up")),
                  Gap(24),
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
          ],
        ),
      ),
    );
  }
}
