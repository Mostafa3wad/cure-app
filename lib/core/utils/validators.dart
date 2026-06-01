/// Input validators
class Validators {
  static String? isValidName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  static String? isValidAddress(String? address) {
    if (address == null || address.trim().isEmpty) {
      return 'Please enter your address';
    }
    return null;
  }

  static String? isValidEmail(String? email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (email == null || email.trim().isEmpty) {
      return 'Please enter your email';
    } else if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your phone number';
    }

    final phone = value.trim().replaceAll(' ', '');

    final internationalRegex = RegExp(r'^\+[0-9]{10,15}$');

    final localRegex = RegExp(r'^(01)[0-9]{9}$');

    if (!internationalRegex.hasMatch(phone) && !localRegex.hasMatch(phone)) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  static String? validateCardHolder(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter cardholder name";
    }
    if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(value)) {
      return "Name must contain letters only";
    }
    if (value.trim().length < 6) {
      return "Name is too short";
    }
    if (value.trim().length > 26) {
      return "Name is too long";
    }
    return null;
  }

  static String? validateCardNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter card number";
    }

    final clean = value.replaceAll(" ", "");
    if (!RegExp(r"^[0-9]+$").hasMatch(clean)) {
      return "Card number must be digits only";
    }
    if (clean.length != 16) {
      return "Card number must be 16 digits";
    }
    return null;
  }

  static String? validateMonth(String? value) {
    if (value == null || value.isEmpty) return "MM";
    final m = int.tryParse(value);
    if (m == null || m < 1 || m > 12) return "Invalid month";
    return null;
  }

  static String? validateYear(String? value) {
    if (value == null || value.isEmpty) return "YY";

    final y = int.tryParse(value);
    if (y == null || y < 24) return "Invalid year";
    return null;
  }

  static String? validateCVV(String? value) {
    if (value == null || value.isEmpty) return "Enter CVV";
    if (value.length != 3) return "CVV must be 3 digits";
    if (!RegExp(r"^[0-9]{3}$").hasMatch(value)) {
      return "Invalid CVV";
    }
    return null;
  }
}
