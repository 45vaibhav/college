import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart'; // Uncomment for real-time data

class Teacher extends StatefulWidget {
  const Teacher({super.key});

  @override
  State<Teacher> createState() => _TeacherState();
}

class _TeacherState extends State<Teacher> {
  // --- MOCK FIREBASE STREAM for all Teachers ---
  Stream<List<Map<String, String>>> _getTeacherStream() async* {
    /*
    // Real Firestore implementation (assuming a public collection 'teachers'):
    return FirebaseFirestore.instance
        .collection('artifacts')
        .doc(__app_id)
        .collection('public')
        .doc('data')
        .collection('teachers')
        .orderBy('fullName')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => {
        'fullName': doc.data()['fullName'] ?? 'Unknown Teacher',
        'department': doc.data()['department'] ?? 'General',
        'email': doc.data()['email'] ?? 'N/A',
        'employeeId': doc.data()['employeeId'] ?? 'N/A',
      }).toList();
    });
    */

    // Mock data for initial display:
    await Future.delayed(const Duration(milliseconds: 500));
    yield [
      {
        'fullName': 'Dr. Shabina Modi',
        'department': 'Computer Science',
        'email': 'smodi@college.edu',
        'employeeId': 'CS-001',
      },
      {
        'fullName': 'Prof. Rohan Kulkarni',
        'department': 'Mechanical Engineering',
        'email': 'rkulkar@college.edu',
        'employeeId': 'ME-015',
      },
      {
        'fullName': 'Dr. Vishal Sharma',
        'department': 'Electrical Engineering',
        'email': 'vsharma@college.edu',
        'employeeId': 'EE-005',
      },
      {
        'fullName': 'Prof. Saee Jambhale',
        'department': 'Civil Engineering',
        'email': 'sjambhale@college.edu',
        'employeeId': 'CE-008',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Faculty Directory"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: StreamBuilder<List<Map<String, String>>>(
        stream: _getTeacherStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.indigo));
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error loading directory: ${snapshot.error}'));
          }

          final teachers = snapshot.data ?? [];

          if (teachers.isEmpty) {
            return const Center(child: Text("No faculty members found."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: teachers.length,
            itemBuilder: (context, index) {
              final teacher = teachers[index];
              return _buildTeacherCard(teacher);
            },
          );
        },
      ),
    );
  }

  Widget _buildTeacherCard(Map<String, String> teacher) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.indigo,
                  child: Icon(Icons.person_pin, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        teacher['fullName']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        teacher['department']!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _buildInfoRow(Icons.email, 'Email:', teacher['email']!),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.badge, 'Employee ID:', teacher['employeeId']!),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  // TODO: Implement a detail screen or direct chat feature
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Contacting ${teacher['fullName']}...')),
                  );
                },
                icon: const Icon(Icons.send, size: 18),
                label: const Text('Send Message'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
