abstract class Rides {
  double distance;
  double kiloPrice;
  Rides(this.distance, this.kiloPrice);
  double price() {
    return distance * kiloPrice;
  }
}
