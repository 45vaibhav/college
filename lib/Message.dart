import 'package:flutter/material.dart';
import 'widgets/bottom_nav.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Messages")),
      body: const Center(
        child: Text("Private chat feature coming soon 💬"),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }
}
