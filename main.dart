void main() {
  RideDispacther ride = RideDispacther();

  Passenger mohammed = Passenger("Mohammed", Wallet("Mohammed", 0, "15 / 11"));
  VIPRide ride1 = VIPRide(1);
  ride.requestRide(mohammed, ride1);
}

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

class Passenger {
  String name;
  Wallet wallet;
  Passenger(this.name, this.wallet) {
    if (this.wallet.balance == 0) this.wallet.balance = 50;
  }
}

abstract class Rides {
  double distance;
  double kiloPrice;
  Rides(this.distance, this.kiloPrice);
  double price() {
    return distance * kiloPrice;
  }
}

class RegularRide extends Rides {
  RegularRide(double distance) : super(distance, 10);
}

class VIPRide extends Rides {
  static const vipTax = 40.00;
  VIPRide(double distance) : super(distance, 25);
  @override
  double price() {
    // TODO: implement price
    return super.price() + vipTax;
  }
}

class RideDispacther {
  void requestRide(Passenger passenger, Rides ride) {
    // if (passenger.wallet.balance == 0) passenger.wallet.balance = 50;
    double price = ride.price();
    if (passenger.wallet.Discount(price)) {
      print(
        '''Hello ${passenger.name} An amount $price L.E has been deducted from your wallet.
Your current balance : ${passenger.wallet.balance} ''',
      );
    } else
      print("${passenger.name}Sorry, insufficient balance");
  }
}
