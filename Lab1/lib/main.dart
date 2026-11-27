import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SalaryCalculator(),
    );
  }
}

class SalaryCalculator extends StatefulWidget {
  const SalaryCalculator({super.key});

  @override
  State<SalaryCalculator> createState() => _SalaryCalculatorState();
}

class _SalaryCalculatorState extends State<SalaryCalculator> {
  final TextEditingController salaryController = TextEditingController();

  String employeeType = 'Standard';
  double taxes = 0;
  double netSalary = 0;

  void calculateSalary() {
    double? grossSalary = double.tryParse(salaryController.text);

    if (grossSalary == null) {
      return;
    }

    double taxRate;

    if (employeeType == 'Standard') {
      taxRate = 0.20;
    } else if (employeeType == 'Redus') {
      taxRate = 0.10;
    } else {
      taxRate = 0;
    }

    setState(() {
      taxes = grossSalary * taxRate;
      netSalary = grossSalary - taxes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator salariu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: salaryController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Salariul brut',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButton<String>(
              value: employeeType,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: 'Standard',
                  child: Text('Standard - 20%'),
                ),
                DropdownMenuItem(
                  value: 'Redus',
                  child: Text('Redus - 10%'),
                ),
                DropdownMenuItem(
                  value: 'Scutit',
                  child: Text('Scutit - 0%'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  employeeType = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculateSalary,
              child: const Text('Calculează'),
            ),

            const SizedBox(height: 30),

            Text(
              'Impozite: ${taxes.toStringAsFixed(2)} lei',
            ),

            Text(
              'Salariu net: ${netSalary.toStringAsFixed(2)} lei',
            ),
          ],
        ),
      ),
    );
  }
}