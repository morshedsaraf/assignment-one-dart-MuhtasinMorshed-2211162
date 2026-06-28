// Question 3: Classes & Objects (Difficulty: 3/5) ⭐⭐⭐
/**
 * EXPECTED OUTPUT:
 * Account: 12345, Holder: Alice, Type: Savings, Balance: 800.0
 * Account: 67890, Holder: Bob, Type: Checking, Balance: 400.0
 * Account: 11111, Holder: Charlie, Type: Savings, Balance: 2000.0
 * Insufficient funds for withdrawal of 1000.0 from account 67890
 */
class BankAccount {
  // 1. Properties
  String accountNumber;
  String accountHolder;
  double balance;
  String accountType;

  // 2. Constructor
  BankAccount(this.accountNumber, this.accountHolder, this.accountType)
      : balance = 0.0;

  // 3. Deposit method
  void deposit(double amount) {
    balance = balance + amount;
  }

  // Withdraw method
  void withdraw(double amount) {
    if (balance >= amount) {
      balance = balance - amount;
    } else {
      print("Insufficient funds for withdrawal of $amount from account $accountNumber");
    }
  }

  // Get balance method
  double getBalance() {
    return balance;
  }

  // Display account info method
  void displayAccountInfo() {
    print("Account: $accountNumber, Holder: $accountHolder, Type: $accountType, Balance: $balance");
  }
}

void main() {
  BankAccount account1 = BankAccount("12345", "Alice", "Savings");
  BankAccount account2 = BankAccount("67890", "Bob", "Checking");
  BankAccount account3 = BankAccount("11111", "Charlie", "Savings");

  account1.deposit(1000.0);
  account2.deposit(500.0);
  account3.deposit(2000.0);

  account1.withdraw(200.0);
  account2.withdraw(100.0);

  account1.displayAccountInfo();
  account2.displayAccountInfo();
  account3.displayAccountInfo();

  account2.withdraw(1000.0);
}