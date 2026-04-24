import 'dart:async';

void main() {
  print("Program started");

  Future.delayed(Duration(seconds: 3), () {
    print("This is an asynchronous task (after 3 seconds)");
  });

  print("Program continues without waiting");
}