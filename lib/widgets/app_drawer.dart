import 'package:flutter/material.dart';
import '../screens/home_page.dart';
import '../screens/profile_page.dart';
import '../screens/settings_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Text("Menu", style: TextStyle(fontSize: 24)),
          ),
          ListTile(
            title: Text("Message Boards"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage()));
            },
          ),
          ListTile(
            title: Text("Profile"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
            },
          ),
          ListTile(
            title: Text("Settings"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()));
            },
          ),
        ],
      ),
    );
  }
}
