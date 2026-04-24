import 'dart:io';

// Function for Addition
void add(double a, double b) {
  print("Addition: ${a + b}");
}

// Function for Subtraction
void subtract(double a, double b) {
  print("Subtraction: ${a - b}");
}

// Function for Multiplication
void multiply(double a, double b) {
  print("Multiplication: ${a * b}");
}

// Function for Division
void divide(double a, double b) {
  if (b != 0) {
    print("Division: ${a / b}");
  } else {
    print("Cannot divide by zero");
  }
}

void main() {
  print("Enter first number:");
  double num1 = double.parse(stdin.readLineSync()!);

  print("Enter second number:");
  double num2 = double.parse(stdin.readLineSync()!);

  add(num1, num2);
  subtract(num1, num2);
  multiply(num1, num2);
  divide(num1, num2);
}