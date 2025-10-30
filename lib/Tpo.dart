import 'package:flutter/material.dart';
import 'widgets/bottom_nav.dart';

class Tpo extends StatefulWidget {
  const Tpo({super.key});

  @override
  State<Tpo> createState() => _TpoState();
}

class _TpoState extends State<Tpo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Training & Placement")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            elevation: 4,
            child: ListTile(
              leading: Icon(Icons.work),
              title: Text("Company Drive - Infosys"),
              subtitle: Text("Apply before 31st Oct, 2025"),
            ),
          ),
          Card(
            elevation: 4,
            child: ListTile(
              leading: Icon(Icons.work_outline),
              title: Text("TCS NQT 2025"),
              subtitle: Text("Click for more details"),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }
}
