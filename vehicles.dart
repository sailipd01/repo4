abstract class Vehicle {
  String make;
  String model;

  Vehicle(this.make, this.model);

  void startEngine();

  void displayInfo() {
    print("Make: $make");
    print("Model: $model");
  }
}

class Car extends Vehicle {
  int numberOfDoors;

  Car(String make, String model, this.numberOfDoors)
      : super(make, model);

  @override
  void startEngine() {
    print("Car engine started with key ignition.");
  }
}

class Motorcycle extends Vehicle {
  bool hasSideCar;

  Motorcycle(String make, String model, this.hasSideCar)
      : super(make, model);

  @override
  void startEngine() {
    print("Motorcycle engine started with kick start.");
  }
}

void main() {
  List<Vehicle> vehicles = [
    Car("Toyota", "Corolla", 4),
    Motorcycle("Yamaha", "R15", false)
  ];

  for (var v in vehicles) {
    v.displayInfo();
    v.startEngine();
  }
}