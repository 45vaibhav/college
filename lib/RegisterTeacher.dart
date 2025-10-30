import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart'; // Uncomment for real auth
// import 'package:cloud_firestore/cloud_firestore.dart'; // Uncomment for Firestore

class RegisterTeacher extends StatefulWidget {
  const RegisterTeacher({super.key});

  @override
  State<RegisterTeacher> createState() => _RegisterteacherState();
}

class _RegisterteacherState extends State<RegisterTeacher> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  String _name = '';
  String _email = '';
  String _password = '';
  String _employeeId = '';
  String _department = 'Computer Science';

  final List<String> _departments = [
    'Computer Science',
    'Mechanical Engineering',
    'Electrical Engineering',
    'Civil Engineering',
    'Applied Sciences'
  ];

  Future<void> _registerTeacher() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _isLoading = true;
      });

      try {
        // --- REAL FIREBASE AUTH & FIRESTORE LOGIC GOES HERE ---
        /*
        // 1. Create user account
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: _email, password: _password);

        // 2. Save teacher profile to a public 'teachers' collection
        await FirebaseFirestore.instance
            .collection('artifacts')
            .doc('your_app_id') // Replace with your __app_id variable
            .collection('public')
            .doc('data')
            .collection('teachers')
            .doc(userCredential.user!.uid)
            .set({
          'fullName': _name,
          'email': _email,
          'role': 'Teacher',
          'employeeId': _employeeId,
          'department': _department,
          'registeredAt': FieldValue.serverTimestamp(),
        });
        */
        // Mocked success delay
        await Future.delayed(const Duration(seconds: 2));

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Teacher $_name registered successfully!'),
                backgroundColor: Colors.green),
          );
          _formKey.currentState!.reset();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Registration Failed: ${e.toString()}'),
                backgroundColor: Colors.red),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register Faculty"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "New Faculty Details",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  _buildTextFormField(
                    'Full Name',
                    Icons.person,
                    (val) => _name = val!,
                    TextInputType.text,
                    (val) => val!.isEmpty ? "Enter name" : null,
                  ),
                  const SizedBox(height: 20),
                  _buildTextFormField(
                    'Email',
                    Icons.email,
                    (val) => _email = val!,
                    TextInputType.emailAddress,
                    (val) => val!.isEmpty ? "Enter email" : null,
                  ),
                  const SizedBox(height: 20),
                  _buildTextFormField(
                    'Password',
                    Icons.lock,
                    (val) => _password = val!,
                    TextInputType.visiblePassword,
                    (val) => val!.length < 6 ? "Password must be 6+ chars" : null,
                    isObscure: true,
                  ),
                  const SizedBox(height: 20),
                  _buildTextFormField(
                    'Employee ID',
                    Icons.badge,
                    (val) => _employeeId = val!,
                    TextInputType.text,
                    (val) => val!.isEmpty ? "Enter Employee ID" : null,
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Department',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
                      prefixIcon: const Icon(Icons.apartment, color: Colors.indigo),
                    ),
                    value: _department,
                    items: _departments.map((String dept) {
                      return DropdownMenuItem<String>(
                        value: dept,
                        child: Text(dept),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _department = newValue!;
                      });
                    },
                  ),
                  const SizedBox(height: 30),
                  _isLoading
                      ? const Center(child: CircularProgressIndicator(color: Colors.indigo))
                      : ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                          ),
                          onPressed: _registerTeacher,
                          child: const Text('Register Teacher', style: TextStyle(fontSize: 18)),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField(
    String label,
    IconData icon,
    void Function(String?) onSaved,
    TextInputType keyboardType,
    String? Function(String?) validator, {
    bool isObscure = false,
  }) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        prefixIcon: Icon(icon, color: Colors.indigo),
      ),
      keyboardType: keyboardType,
      obscureText: isObscure,
      validator: validator,
      onSaved: onSaved,
    );
  }
}
