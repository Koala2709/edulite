import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  static const routeName = '/profile';
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameCtr = TextEditingController();
  final _classCtr = TextEditingController();
  bool _loading = true;

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    _nameCtr.text = sp.getString('username') ?? '';
    _classCtr.text = sp.getString('class') ?? '';
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString('username', _nameCtr.text.trim());
    await sp.setString('class', _classCtr.text.trim());
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Profil disimpan")));
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtr.dispose();
    _classCtr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return Scaffold(body: Center(child: CircularProgressIndicator()));
    return Scaffold(
      appBar: AppBar(title: Text("Profil")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          CircleAvatar(radius: 40, child: Icon(Icons.person, size: 48)),
          SizedBox(height: 12),
          TextField(controller: _nameCtr, decoration: InputDecoration(labelText: "Nama")),
          SizedBox(height: 8),
          TextField(controller: _classCtr, decoration: InputDecoration(labelText: "Kelas")),
          Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: _save, child: Text("Simpan")),
          )
        ]),
      ),
    );
  }
}
