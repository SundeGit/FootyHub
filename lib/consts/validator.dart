class MyValidators {
  MyValidators._();

  static String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Unesi email';
    }
    if (!RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(value.trim())) {
      return 'Unesi ispravan email';
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unesi lozinku';
    }
    if (value.length < 6) {
      return 'Najmanje 6 karaktera';
    }
    return null;
  }

  static String? usernameValidator(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Najmanje 3 karaktera';
    }
    return null;
  }
}