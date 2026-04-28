import 'package:newst/imports.dart';

mixin FormHelperMixin<T extends StatefulWidget> on State<T> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameC = TextEditingController();
  final TextEditingController emailC = TextEditingController();
  final TextEditingController passwordC = TextEditingController();
  final TextEditingController confirmPasswordC = TextEditingController();
  final TextEditingController searchC = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    nameC.dispose();
    emailC.dispose();
    passwordC.dispose();
    confirmPasswordC.dispose();
    searchC.dispose();
  }

    String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please Enter Your Name.";
    }
    return null;
  }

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
}