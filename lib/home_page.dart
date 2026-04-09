import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(backgroundColor: Colors.indigo, child: Text("S", style: TextStyle(color: Colors.white))),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome back,", style: TextStyle(color: Colors.grey, fontSize: 12)),
            Text("SIFAT BIN ISLAM", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: Colors.black))],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Total Balance", style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 10),
                  Text("\$8,945.32", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Savings: \$5,500", style: TextStyle(color: Colors.white70)),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text("Recent Transactions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _transactionItem(Icons.movie, "Netflix Subscription", "Entertainment", "-\$19.99", Colors.red),
            _transactionItem(Icons.coffee, "Coffee Shop", "Food & Drink", "-\$4.50", Colors.red),
            _transactionItem(Icons.wallet, "Salary Deposit", "Income", "+\$3500.00", Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _transactionItem(IconData icon, String title, String sub, String amount, Color amtColor) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: Colors.grey[100], child: Icon(icon, color: Colors.black)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(sub),
      trailing: Text(amount, style: TextStyle(color: amtColor, fontWeight: FontWeight.bold)),
    );
  }
}