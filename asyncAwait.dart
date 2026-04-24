import 'dart:async';

Future<String> fetchUserData() async {
  await Future.delayed(Duration(seconds: 3));
  return "User data fetched successfully";
}

void main() async {
  print("Fetching user data...");

  String data = await fetchUserData();

  print(data);
  print("Process completed");
}