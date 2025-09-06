// ignore_for_file: public_member_api_docs, sort_constructors_first
class Human {
  String name;
  int _numberOfArms = 2;
  Human({required this.name});
  void view() {
    print("Name : $name");
    print("Number Of Arms : $_numberOfArms");
  }

  void set numberOfArms(int numOfArms) {
    if (numOfArms >= 0 && numOfArms <= 2) {
      _numberOfArms = numOfArms;
    }
  }

  int get numberOfArms => _numberOfArms;
}

/*class user {
  String email;
  String password;
  user({required this.email, required this.password}) {
    this.email = email + "@gmail.com";
    this.password = password;
  }
  void view() {
    print("Email : $email");
    print("Password : $password");
  }
} */
class User {
  String _email = '';
  //String password;
  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  void view() {
    print('email: $_email');
   // print('password: $password');
  }

  // Setter method with validation
  set email(String value) {
    if (_emailRegex.hasMatch(value)) {
      _email = value;
    } else {
      throw FormatException('Invalid email format');
    }
  }

  // Getter method
  String get email => _email;

  // Validation method (optional)
  bool isValidEmail(String email) {
    return _emailRegex.hasMatch(email);
  }
}

void main() {
  final validator = User();

  try {
    // Set valid email
    validator.email = 'test@example.com';
    print('Current email: ${validator.email}');

    // Try to set invalid email
    validator.email = 'invalid.email';
  } catch (e) {
    print('Error: $e');
  }

  // Using the validation method
  print('Is valid: ${validator.isValidEmail('another@test.com')}');
  print('Is valid: ${validator.isValidEmail('bad-email')}');
}/*
  user user1 = user(email: "mostafa", password: "1234");
  user1.view();*/

