// Define InterestBearing interface
abstract class InterestBearing {
  double calculateInterest();
}

// Abstract base class: BankAccount
abstract class BankAccount {
  final int _accountNumber;
  final String _accountHolderName;
  double _balance;

  BankAccount(this._accountNumber, this._accountHolderName, this._balance);

  // Getters and Setters (Encapsulation)
  int get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  double get balance => _balance;

  set balance(double amount) {
    if (amount < 0) {
      print('Balance cannot be negative.');
    } else {
      _balance = amount;
    }
  }

  // Abstract methods (Abstraction)
  void deposit(double amount);
  void withdraw(double amount);

  // Common method for displaying info
  void displayAccountInfo() {
    print('-----------------------------');
    print('Account Number: $_accountNumber');
    print('Account Holder: $_accountHolderName');
    print('Balance: \$$_balance');
  }
}

// SavingsAccount class (Inheritance + Polymorphism)
class SavingsAccount extends BankAccount implements InterestBearing {
  static const double _minBalance = 500.0;
  static const double _interestRate = 0.02;
  int _withdrawalCount = 0;
  static const int _withdrawalLimit = 3;

  SavingsAccount(super.accountNumber, super.accountHolderName, super.balance);

  @override
  void deposit(double amount) {
    _balance += amount;
    print('Deposited \$$amount to Savings Account. New balance: \$$_balance');
  }

  @override
  void withdraw(double amount) {
    if (_withdrawalCount >= _withdrawalLimit) {
      print('Withdrawal limit reached for this month.');
      return;
    }
    if (_balance - amount < _minBalance) {
      print('Cannot withdraw. Minimum balance of \$$_minBalance required.');
    } else {
      _balance -= amount;
      _withdrawalCount++;
      print('Withdrew \$$amount from Savings Account. New balance: \$$_balance');
    }
  }

  @override
  double calculateInterest() {
    double interest = _balance * _interestRate;
    print('Interest for Savings Account: \$$interest');
    return interest;
  }
}

// CheckingAccount class
class CheckingAccount extends BankAccount {
  static const double _overdraftFee = 35.0;

  CheckingAccount(super.accountNumber, super.accountHolderName, super.balance);

  @override
  void deposit(double amount) {
    _balance += amount;
    print('Deposited \$$amount to Checking Account. New balance: \$$_balance');
  }

  @override
  void withdraw(double amount) {
    _balance -= amount;
    if (_balance < 0) {
      _balance -= _overdraftFee;
      print('Overdraft! Fee of \$$_overdraftFee applied.');
    }
    print('Withdrew \$$amount from Checking Account. New balance: \$$_balance');
  }
}

// PremiumAccount class
class PremiumAccount extends BankAccount implements InterestBearing {
  static const double _minBalance = 10000.0;
  static const double _interestRate = 0.05;

  PremiumAccount(super.accountNumber, super.accountHolderName, super.balance);

  @override
  void deposit(double amount) {
    _balance += amount;
    print('Deposited \$$amount to Premium Account. New balance: \$$_balance');
  }

  @override
  void withdraw(double amount) {
    if (_balance - amount < _minBalance) {
      print('Cannot withdraw. Minimum balance of \$$_minBalance required.');
    } else {
      _balance -= amount;
      print('Withdrew \$$amount from Premium Account. New balance: \$$_balance');
    }
  }

  @override
  double calculateInterest() {
    double interest = _balance * _interestRate;
    print('Interest for Premium Account: \$$interest');
    return interest;
  }
}

// Bank class to manage accounts
class Bank {
  final List<BankAccount> _accounts = [];

  void createAccount(BankAccount account) {
    _accounts.add(account);
    print('Account created for ${account.accountHolderName}');
  }

  BankAccount? findAccount(int accountNumber) {
    return _accounts.firstWhere(
      (acc) => acc.accountNumber == accountNumber,
      orElse: () => throw Exception('Account not found'),
    );
  }

  void transfer(int fromAccNum, int toAccNum, double amount) {
    try {
      BankAccount fromAcc = findAccount(fromAccNum)!;
      BankAccount toAcc = findAccount(toAccNum)!;

      fromAcc.withdraw(amount);
      toAcc.deposit(amount);
      print('Transfer of \$$amount completed from $fromAccNum to $toAccNum.');
    } catch (e) {
      print('Transfer failed: ${e.toString()}');
    }
  }

  void generateReport() {
    print('\n=== Bank Accounts Report ===');
    for (var account in _accounts) {
      account.displayAccountInfo();
    }
  }
}

// Main method to test everything
void main() {
  Bank bank = Bank();

  var acc1 = SavingsAccount(1001, 'Anubhav', 2000);
  var acc2 = CheckingAccount(1002, 'Atmou', 500);
  var acc3 = PremiumAccount(1003, 'Sagar', 15000);

  bank.createAccount(acc1);
  bank.createAccount(acc2);
  bank.createAccount(acc3);

  acc1.deposit(300);
  acc1.withdraw(100);
  acc1.calculateInterest();

  acc2.withdraw(700);
  acc2.deposit(200);

  acc3.withdraw(2000);
  acc3.calculateInterest();

  bank.transfer(1001, 1002, 100);
  bank.generateReport();
}
