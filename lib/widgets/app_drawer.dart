import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: .zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: const Color(0xFF4A90E2)),
            child: Text('News Categories'),
          ),
          ListTile(leading: Icon(Icons.article), title: Text('data')),
          ListTile(leading: Icon(Icons.article), title: Text('data')),
          ListTile(leading: Icon(Icons.article), title: Text('data')),
          ListTile(leading: Icon(Icons.article), title: Text('data')),
          Divider(),
          ListTile(leading: Icon(Icons.article), title: Text('data')),

        ],
      ),
    );
  }
}
