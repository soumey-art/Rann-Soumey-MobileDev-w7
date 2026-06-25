import 'package:flutter/material.dart';

class TemperatureScreen extends StatefulWidget {
  const TemperatureScreen({super.key, required this.onFinish});

  final VoidCallback onFinish;

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  final TextEditingController controller = TextEditingController();

  double? result;

  final InputDecoration inputDecoration = InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white, width: 1.0),
      borderRadius: BorderRadius.circular(12),
    ),
    hintText: 'Enter a temperature',
    hintStyle: const TextStyle(color: Colors.white),
  );
  double input = 0;
  double toFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }

  void convert() {
    final input = double.tryParse(controller.text);
    if (input == null) return;
    setState(() {
      result = toFahrenheit(input);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.thermostat_outlined,
              size: 120,
              color: Colors.white,
            ),

            const Center(
              child: Text(
                "Converter",
                style: TextStyle(color: Colors.white, fontSize: 45),
              ),
            ),

            const SizedBox(height: 50),

            const Text("Temperature in Degrees:"),

            const SizedBox(height: 10),

            TextField(
              controller: controller,
              decoration: inputDecoration,
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 30),
            const Text("Temperature in Fahrenheit:"),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                result == null ? '0.00°F' : '${result!.toStringAsFixed(2)}°F',
              ),
            ),

            const SizedBox(height: 10),
            ElevatedButton(onPressed: convert, child: const Text("Convert")),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: widget.onFinish,
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}
