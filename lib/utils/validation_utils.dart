class ValidationUtils {
  /// Validate email format
  static String? validateEmail(String? value, String emptyMessage, String invalidMessage) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (!value.contains('@')) {
      return invalidMessage;
    }
    return null;
  }
  
  /// Validate password
  static String? validatePassword(String? value, String emptyMessage, String minLengthMessage, int minLength) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (value.length < minLength) {
      return minLengthMessage;
    }
    return null;
  }
  
  /// Validate name
  static String? validateName(String? value, String emptyMessage, String minLengthMessage, int minLength) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (value.length < minLength) {
      return minLengthMessage;
    }
    return null;
  }
  
  /// Validate phone number
  static String? validatePhone(String? value, String emptyMessage) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    return null;
  }
  
  /// Validate pincode
  static String? validatePincode(String? value, String emptyMessage, String invalidMessage, int length) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (value.length != length) {
      return invalidMessage;
    }
    return null;
  }
  
  /// Validate required field
  static String? validateRequired(String? value, String message) {
    if (value == null || value.isEmpty) {
      return message;
    }
    return null;
  }
  
  /// Validate password match
  static String? validatePasswordMatch(String? value, String? matchValue, String emptyMessage, String mismatchMessage) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (value != matchValue) {
      return mismatchMessage;
    }
    return null;
  }
}
