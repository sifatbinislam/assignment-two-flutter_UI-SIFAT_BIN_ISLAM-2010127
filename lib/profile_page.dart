import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text("User Profile", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              const CircleAvatar(radius: 50, backgroundColor: Colors.indigo, child: Text("SN", style: TextStyle(color: Colors.white, fontSize: 30))),
              const SizedBox(height: 30),
              _profileField("Name", "SIFAT BIN ISLAM"),
              _profileField("Student ID", "2010127"),
              _profileField("Email", "2010127@iub.edu.bd"),
              _profileField("Bio / Story", "I am a student at IUB passionate about mobile UI/UX. I believe financial health is key to success, and I'm building this app to master Flutter!"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileField(String label, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey[200]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 5),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        ],
      ),
    );
  }
}