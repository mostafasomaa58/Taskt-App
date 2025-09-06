abstract class BasicParking {
  void parkCar();
  void unParkCar();
  int capacityParking();
}

abstract class PaidParkingOperations {
  double calculateCost(int hours);
  void doPayment();
}

class FreeParking implements BasicParking {
  @override
  int capacityParking() {
    return 10;
  }

  @override
  void parkCar() {
    print("Done Parking");
  }

  @override
  void unParkCar() {
    print("Done UnParking");
  }
}

class PaidParking implements BasicParking, PaidParkingOperations {
  @override
  double calculateCost(int hours) {
    return hours * 20;
  }

  @override
  int capacityParking() {
    return 5;
  }

  @override
  void doPayment() {
    print("Paid Parking");
  }

  @override
  void parkCar() {
    print("Done Parking");
  }

  @override
  void unParkCar() {
    print("Done UnParking");
  }
}

abstract class CompleteParking implements BasicParking, PaidParkingOperations {}

void main() {
  
  FreeParking freeParking = FreeParking();
  freeParking.parkCar();
  freeParking.unParkCar();
  print("Free parking capacity: ${freeParking.capacityParking()}");


  PaidParking paidParking = PaidParking();
  paidParking.parkCar();
  print("Cost for 7 hours: \$${paidParking.calculateCost(7)}");
  paidParking.doPayment();
  paidParking.unParkCar();
}