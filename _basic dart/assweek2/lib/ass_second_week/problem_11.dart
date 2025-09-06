abstract class PaymentMethod {
  void processPayment(double amount);
}

class CreditCard implements PaymentMethod {
  final String cardNumber;
  
  CreditCard(this.cardNumber);
  
  @override
  void processPayment(double amount) {
    print('Processing credit card payment of $amount with card number $cardNumber');
  }
}

class PayPal implements PaymentMethod {
  final String email;
  
  PayPal(this.email);
  
  @override
  void processPayment(double amount) {
    print('Processing paypal payment of $amount with email $email');
  }
}

class CryptoPayment implements PaymentMethod {
  final String walletAddress;
  
  CryptoPayment(this.walletAddress);
  
  @override
  void processPayment(double amount) {
    print('Processing crypto payment of $amount with wallet $walletAddress');
  }
}

class PaymentProcessor {
  void processPayment(PaymentMethod paymentMethod, double amount) {
    paymentMethod.processPayment(amount);
  }
}

void main() {
  final processor = PaymentProcessor();
  
  processor.processPayment(CreditCard('1234-5678-9012-3456'), 100.0);
  processor.processPayment(PayPal('user@example.com'), 50.0);
  processor.processPayment(CryptoPayment('0x123abc'), 75.0);
  
  final payments = [
    CreditCard('1111-2222-3333-4444'),
    PayPal('mostafa472@gmai..com'),
    CryptoPayment('0x456def'),
  ];
  
  for (var payment in payments) {
    processor.processPayment(payment, 25.0);
  }
}