import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import 'material_detail_screen.dart';

class MaterialsListScreen extends StatelessWidget {
  static const routeName = '/materials';
  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final materials = appState.materials;

    return Scaffold(
      appBar: AppBar(title: Text("Daftar Materi")),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: materials.length,
        itemBuilder: (context, i) {
          final m = materials[i];
          return Card(
            child: ListTile(
              leading: Image.asset(m.thumbnail, width: 64, height: 64, fit: BoxFit.cover),
              title: Text(m.title),
              subtitle: Text(m.content, maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, MaterialDetailScreen.routeName, arguments: {'id': m.id}),
            ),
          );
        },
      ),
    );
  }
}
