import 'passenger.dart';
import 'ride_dispacther.dart';
import 'rides.dart';
import 'v_i_p_ride.dart';
import 'wallet.dart';

void main() {
  RideDispacther ride = RideDispacther();

  Passenger mohammed = Passenger("Mohammed", Wallet("Mohammed", 0, "15 / 11"));
  VIPRide ride1 = VIPRide(1);
  ride.requestRide(mohammed, ride1);
}
