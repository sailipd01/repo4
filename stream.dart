import 'dart:async';

void main() {
  // Create a broadcast stream controller
  StreamController<double> controller = StreamController.broadcast();

  // Emit temperature values every 1 second
  int count = 0;
  Timer.periodic(Duration(seconds: 1), (timer) {
    count++;
    double temp = 20.00 + count; // sample temperature
    controller.add(temp);

    if (count == 5) {
      controller.close();
      timer.cancel();
    }
  });

  // Listener 1: Display raw temperature values
  controller.stream.listen((temp) {
    print("Celsius: $temp °C");
  });

  // Listener 2: Convert to Fahrenheit and display (using map)
  controller.stream
      .where((temp) => temp > 22) // filter condition
      .map((temp) => (temp * 9 / 5) + 32) // convert to Fahrenheit
      .listen((fahrenheit) {
    print("Fahrenheit (>22°C): $fahrenheit °F");
  });
}