import 'package:flutter/material.dart';
import 'Activity.dart';
import 'Message.dart';
import 'Profile.dart';
import 'Search.dart';
import 'Tpo.dart';
import 'Teacher.dart';
import 'RegisterTeacher.dart'; // Import the new Teacher registration page

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;
  final String _userName = "Prathamesh Diwane"; // Replace with user data from Firebase

  final List<Map<String, dynamic>> _quickAccessItems = [
    {"label": "Activity", "icon": Icons.event, "page":  Activity()},
    {"label": "Messages", "icon": Icons.message, "page":  Message()},
    {"label": "TPO", "icon": Icons.school, "page":  Tpo()},
    {"label": "Profile", "icon": Icons.person, "page":  Profile()},
    {"label": "Teacher", "icon": Icons.person_pin_outlined, "page":  Teacher()},
  ];

  final List<Map<String, String>> _recentActivities = [
    {"title": "New Internship Alert", "description": "Tech Innovators Inc. is hiring...", "time": "5m ago"},
    {"title": "Placement Drive Successful", "description": "25 students placed at top firms.", "time": "1h ago"},
  ];

  final Map<String, String> _latestMessage = {
    "sender": "Dr. Shabina Modi",
    "snippet": "Present all student at time 10:30 for Presentation",
    "avatar": "https://placehold.co/40x40/4f46e5/FFFFFF?text=DM" // Placeholder image
  };

  final Map<String, String> _tpoSpotlight = {
    "company": "Data Insights Co.",
    "jobTitle": "Data Analyst",
    "deadline": "2024-04-20",
    "logo": "https://placehold.co/60x60/d41111/FFFFFF?text=DIC" // Placeholder image
  };

  void _navigateToPage(Widget page) {
    // Navigates using push to keep Home as the base
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Portal"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _navigateToPage( Search()),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => _navigateToPage(Profile()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeHeader(),
            const SizedBox(height: 24),
            _buildQuickAccessCards(),
            const SizedBox(height: 24),
            _buildRecentActivityWidget(),
            const SizedBox(height: 24),
            _buildMessagePreviewWidget(),
            const SizedBox(height: 24),
            _buildTpoSpotlightWidget(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigates to the Teacher registration form
          _navigateToPage(const RegisterTeacher());
        },
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          // This ensures the page navigation is handled by the cards/appbar
          // The bottom nav primarily shows selection/current status on the home screen
          setState(() {
            _selectedIndex = index;
          });
          _navigateToPage(_quickAccessItems[index]['page']);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.event), label: "Activity"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Messages"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "TPO"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.person_pin_outlined), label: "Teacher"),
        ],
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hello, $_userName!",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.indigo[900],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Welcome to your portal.",
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAccessCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate item width for a responsive two-column grid
        final itemWidth = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12.0,
          runSpacing: 12.0,
          children: _quickAccessItems.map((item) {
            return GestureDetector(
              onTap: () => _navigateToPage(item['page']),
              child: Container(
                width: itemWidth,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'], size: 36, color: Colors.indigo),
                    const SizedBox(height: 8),
                    Text(
                      item['label'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildRecentActivityWidget() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Recent Activity",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ..._recentActivities.map((activity) => _buildRecentActivityCard(activity)).toList(),
            TextButton(
              onPressed: () => _navigateToPage(Activity()),
              child: const Text('View All Activities', style: TextStyle(color: Colors.indigo)),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivityCard(Map<String, String> activity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.indigo.withOpacity(0.1),
            child: const Icon(Icons.info_outline, color: Colors.indigo),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity["title"]!,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  activity["description"]!,
                  style: TextStyle(color: Colors.grey[600]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Text(activity["time"]!),
        ],
      ),
    );
  }

  Widget _buildMessagePreviewWidget() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Latest Message",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(_latestMessage["avatar"]!),
              ),
              title: Text(
                _latestMessage["sender"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                _latestMessage["snippet"]!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _navigateToPage( Message()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTpoSpotlightWidget() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "TPO Spotlight",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(_tpoSpotlight["logo"]!),
                backgroundColor: Colors.transparent,
              ),
              title: Text(
                _tpoSpotlight["jobTitle"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                _tpoSpotlight["company"]!,
                style: TextStyle(color: Colors.grey[600]),
              ),
              trailing: Text(
                "Deadline: ${_tpoSpotlight["deadline"]!}",
                style: const TextStyle(fontSize: 12, color: Colors.red),
              ),
              onTap: () => _navigateToPage( Tpo()),
            ),
          ],
        ),
      ),
    );
  }
}
