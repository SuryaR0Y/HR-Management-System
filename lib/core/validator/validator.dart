class Validators {
  static bool validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return false;
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return false;
    }
    return true;
  }

  static bool validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return false;
    }
    return true;
  }
}
