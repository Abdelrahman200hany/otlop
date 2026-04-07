abstract class AppValidator {
  // ================= EMAIL =================
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return 'البريد الإلكتروني غير صالح';
    }

    return null;
  }

  // ================= PASSWORD =================
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }

    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }

    return null;
  }

  // ================= NAME =================
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'الاسم مطلوب';
    }

    if (value.length < 3) {
      return 'الاسم قصير جدًا';
    }

    return null;
  }

  // ================= OTP =================
  static String? validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }

    if (value.length != 1) {
      return '';
    }

    return null;
  }
}
