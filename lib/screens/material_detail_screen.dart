import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class MaterialDetailScreen extends StatelessWidget {
  static const routeName = '/material_detail';
  final int materialId;

  const MaterialDetailScreen({required this.materialId});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final material = appState.getMaterialById(materialId);

    return Scaffold(
      appBar: AppBar(title: Text(material.title)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              material.thumbnail,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 12),
            Text(
              material.title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              material.content,
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
