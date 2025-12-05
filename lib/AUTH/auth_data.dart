String? savedEmail;
String? savedPassword;

bool login(String email, String password) {
  if (savedEmail == null || savedPassword == null) {
    return false; 
  }
  return email == savedEmail && password == savedPassword;
}
