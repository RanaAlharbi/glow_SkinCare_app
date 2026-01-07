class AuthController {
  
  // Email Validation
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";// it will print this if user didn't enter anything in textfeild of the email 
    }
    return null;
  }

  // Password Validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required"; // it will print this if user didn't enter anything in textfeild of the password 
    }
    if (value.length < 8) {
      return "Password must be at least 8"; // if the numbers are less than 8
    }
    return null;
  }

  // Confirm Password Validation
  String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return "Confirm password is required"; 
    }
    if (value != password) { // if dosn't match 
      return "Passwords do not match";
    }
    return null;
  }
}
