class Validators {
  static String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please Enter Your Email.";
    }
    if (!value.endsWith("@gmail.com")) {
      return "Invalid Email Format!";
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please Enter Your Password.";
    }
    if (value.length < 8) {
      return "Password should be 8 chars or more!";
    }
    return null;
  }

  static String? confirmPasswordValidator(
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
