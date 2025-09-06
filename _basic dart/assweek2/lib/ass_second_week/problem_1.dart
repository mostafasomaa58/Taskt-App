class BankAccount {
  String accountID;
  double balance;

  BankAccount.withBalance(this.accountID, this.balance);

  BankAccount(this.accountID) : balance = 0;

  void withdraw(double amount) {
    if (balance >= amount) {
      balance -= amount;
    }
  }

  void deposit(double amount) {
    balance += amount;
  }
}

void main() {
  BankAccount account1 = BankAccount.withBalance("12345", 1000);
  account1.deposit(500);
  account1.withdraw(200);
  print("Account ${account1.accountID} balance: \$${account1.balance}");
 

  BankAccount account2 = BankAccount("45678");
  account2.deposit(300);
  print("Account ${account2.accountID} balance: \$${account2.balance}");
}
