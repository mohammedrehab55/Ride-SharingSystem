class Wallet {
  String name = "";
  double _balance = 0.0;
  String eX_Date = "";

  Wallet(String name, double amount, String eX_Date) {
    balance = amount;
    this.name = name;
    this.eX_Date = eX_Date;
  }
  double get balance => _balance;

  set balance(double amount) {
    if (amount > 0) {
      // to validate
      _balance = amount;
    }
  }

  bool Discount(double amount) {
    if (amount > 0 && _balance > amount) {
      _balance -= amount;
      return true;
    }
    return false;
  }
}
