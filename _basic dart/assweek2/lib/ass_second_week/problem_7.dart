class UserRepository {
  void saveUser(String name) {
    
    print('Saving user: $name to database');
  }
}

class EmailService {
  void sendWelcomeEmail(String email) {
    
    print('Sending welcome email to: $email');
  }
}

class UserManager {
  final UserRepository _userRepository;
  final EmailService _emailService;
  
  UserManager(this._userRepository, this._emailService);
  
  void registerUser(String name, String email) {
    _userRepository.saveUser(name);
    _emailService.sendWelcomeEmail(email);
  }
}

void main() {
  final userRepository = UserRepository();
  final emailService = EmailService();
  final userManager = UserManager(userRepository, emailService);
  
  userManager.registerUser('Mostafa Somaa ', 'mostafa24562@gmail.com');
}