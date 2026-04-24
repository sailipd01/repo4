import 'dart:io';
void main() {
  try {
    print("Enter your numerical ID:");
    String? input = stdin.readLineSync();

    int id = int.parse(input!);

    print("Your ID is: $id");
  } 
  catch (e) {
    print("Error: Please enter a valid numerical value.");
  } 
  finally {
    print("Program execution completed.");
  }
}