import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  double? bmiResult;
  String category = '';
  Color categoryColor = Colors.grey;

  void calculateBmi() {
    final double? heightCm = double.tryParse(heightController.text);
    final double? weightKg = double.tryParse(weightController.text);

    if (heightCm == null || weightKg == null || heightCm <= 0 || weightKg <= 0) {
      setState(() {
        bmiResult = null;
        category = 'Please enter valid numbers';
        categoryColor = Colors.red;
      });
      return;
    }

    final double heightM = heightCm / 100;
    final double bmi = weightKg / (heightM * heightM);

    String cat;
    Color color;

    if (bmi < 18.5) {
      cat = 'Underweight';
      color = Colors.blue;
    } else if (bmi < 25) {
      cat = 'Normal weight';
      color = Colors.green;
    } else if (bmi < 30) {
      cat = 'Overweight';
      color = Colors.orange;
    } else {
      cat = 'Obese';
      color = Colors.red;
    }

    setState(() {
      bmiResult = bmi;
      category = cat;
      categoryColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Height (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: calculateBmi,
              child: const Text('Calculate BMI'),
            ),
            const SizedBox(height: 32),
            if (bmiResult != null)
              Column(
                children: [
                  Text(
                    bmiResult!.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    category,
                    style: TextStyle(fontSize: 20, color: categoryColor, fontWeight: FontWeight.w600),
                  ),
                ],
              )
            else if (category.isNotEmpty)
              Text(category, style: const TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}