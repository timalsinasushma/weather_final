class Validators {

  static String? validateEmail(String value) {

    if (value.isEmpty) {
      return "Email required";
    }

    if (!value.contains("@")) {
      return "Invalid email";
    }

    return null;
  }

  static String? validatePassword(String value) {

    if (value.isEmpty) {
      return "Password required";
    }

    if (value.length < 4) {
      return "Password too short";
    }

    return null;
  }

}