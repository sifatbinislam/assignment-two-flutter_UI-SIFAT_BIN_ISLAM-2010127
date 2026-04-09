import 'package:flutter/material.dart';

class SelectionPage extends StatelessWidget {
  const SelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Reports"), centerTitle: true, backgroundColor: Colors.white, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Monthly Spending Report", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Text("Total Expenses", style: TextStyle(color: Colors.grey)),
            const Text("-\$1270.00", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.redAccent)),
            const SizedBox(height: 30),
            const Text("Spending Breakdown", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _breakdownItem("Food & Drink", 0.35, Colors.red),
            _breakdownItem("Shopping", 0.25, Colors.blue),
            _breakdownItem("Housing", 0.22, Colors.orange),
            _breakdownItem("Transport", 0.12, Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _breakdownItem(String label, double percent, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(label), Text("${(percent * 100).toInt()}%")],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: percent, color: color, backgroundColor: Colors.grey[200], minHeight: 8),
        ],
      ),
    );
  }
}