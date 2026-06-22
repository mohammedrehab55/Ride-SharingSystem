import 'wallet.dart';

class Passenger {
  String name;
  Wallet wallet;
  Passenger(this.name, this.wallet) {
    if (this.wallet.balance == 0) this.wallet.balance = 50;
  }
}
