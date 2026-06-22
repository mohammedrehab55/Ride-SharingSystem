import 'rides.dart';

class VIPRide extends Rides {
  static const vipTax = 40.00;
  VIPRide(double distance) : super(distance, 25);
  @override
  double price() {
    // TODO: implement price
    return super.price() + vipTax;
  }
}
