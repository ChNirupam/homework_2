import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'chat_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final boards = [
    {"name": "General Discussion", "icon": Icons.forum},
    {"name": "College Life", "icon": Icons.school},
    {"name": "Technology", "icon": Icons.computer},
    {"name": "Sports", "icon": Icons.sports_soccer},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Message Boards")),
      drawer: AppDrawer(),
      body: ListView.builder(
        itemCount: boards.length,
        itemBuilder: (_, index) {
          return ListTile(
            leading: Icon(boards[index]["icon"] as IconData),
            title: Text(boards[index]["name"] as String),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatPage(boardName: boards[index]["name"] as String),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
