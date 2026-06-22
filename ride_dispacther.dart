import 'passenger.dart';
import 'rides.dart';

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
