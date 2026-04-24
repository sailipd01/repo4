class Employee {
  String _name;
  double _hourlyRate;

  Employee(this._name, this._hourlyRate);

  set hourlyRate(double rate) {
    if (rate < 0) {
      print("Invalid hourly rate! Setting to 0.0");
      _hourlyRate = 0.0;
    } else {
      _hourlyRate = rate;
    }
  }

  double get yearlySalary {
    return 2080 * _hourlyRate;
  }

  void display() {
    print("Employee Name: $_name");
    print("Hourly Rate: $_hourlyRate");
    print("Yearly Salary: $yearlySalary");
  }
}

void main() {
  Employee emp = Employee("John", 20.0);

  print("Initial Details:");
  emp.display();

  print("\nUpdating hourly rate to 25:");
  emp.hourlyRate = 25.0;
  emp.display();

  print("\nUpdating hourly rate to -10:");
  emp.hourlyRate = -10.0;
  emp.display();
}