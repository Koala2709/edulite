import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _controller = TextEditingController();
  bool _loading = false;

  Future<void> _saveAndGo() async {
    final name = _controller.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Masukkan nama dulu")));
      return;
    }
    setState(() => _loading = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', name);
    // small delay to show action
    await Future.delayed(Duration(milliseconds: 400));
    setState(() => _loading = false);
    Navigator.pushReplacementNamed(context, DashboardScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Spacer(),
            Icon(Icons.lightbulb, size: 96, color: Colors.blue),
            SizedBox(height: 12),
            Text("Selamat datang di EduLite", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: "Nama Pengguna", border: OutlineInputBorder()),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _saveAndGo,
                child: _loading ? CircularProgressIndicator(color: Colors.white) : Text("Mulai Belajar"),
              ),
            ),
            Spacer(),
            Text("Versi 0.1"),
            SizedBox(height: 12),
          ]),
        ),
      ),
    );
  }
}
