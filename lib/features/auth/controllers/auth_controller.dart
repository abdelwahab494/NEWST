import 'package:newst/imports.dart';

class AuthController extends ChangeNotifier {
  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please Enter Your Email.";
    }
    if (!value.endsWith("@gmail.com")) {
      return "Invalid Email Format!";
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please Enter Your Password.";
    }
    if (value.length < 8) {
      return "Password should be 8 chars or more!";
    }
    return null;
  }

  String? confirmPasswordValidator(
    String? value, {
    required String? password,
    required String? confirmPassword,
  }) {
    if (value == null || value.trim().isEmpty) {
      return "Please Confirm Your Password.";
    }
    if (password != confirmPassword) {
      return "Password doesn't match";
    }
    return null;
  }

  Future<void> signIn({
    required BuildContext context,
    required GlobalKey<FormState> formKey,
    required String email,
    required String password,
  }) async {
    if (!formKey.currentState!.validate()) return;
    final String? savedEmail = AuthHelper.getUserEmail();
    final String? savedPassword = AuthHelper.getUserPassword();
    if (savedEmail != null &&
        savedEmail == email &&
        savedPassword != null &&
        savedPassword == password) {
      await AuthHelper.setLoginBool(true);
      if (!context.mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (c) => RootScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade800,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          content: Row(
            children: const [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Invalid email or password",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          showCloseIcon: true,
        ),
      );
    }
  }

  Future<void> signUp({
    required BuildContext context,
    required GlobalKey<FormState> formKey,
    required String email,
    required String password,
  }) async {
    if (!formKey.currentState!.validate()) return;
    final String? savedEmail = AuthHelper.getUserEmail();
    if (savedEmail != null && savedEmail == email) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade800,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          content: Row(
            children: const [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "This email is already registered",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          showCloseIcon: true,
        ),
      );
    } else {
      await AuthHelper.setUserEmail(email);
      await AuthHelper.setUserPassword(password);
      await AuthHelper.setLoginBool(true);
      if (!context.mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (c) => RootScreen()));
    }
  }
}
