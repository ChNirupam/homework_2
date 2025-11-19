import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatPage extends StatefulWidget {
  final String boardName;
  const ChatPage({super.key, required this.boardName});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final messageController = TextEditingController();

  void sendMessage() async {
    if (messageController.text.trim().isEmpty) return;

    await FirebaseFirestore.instance
        .collection("boards")
        .doc(widget.boardName)
        .collection("messages")
        .add({
      "message": messageController.text.trim(),
      "user": FirebaseAuth.instance.currentUser!.email,
      "timestamp": FieldValue.serverTimestamp(),
    });

    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.boardName)),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection("boards")
                  .doc(widget.boardName)
                  .collection("messages")
                  .orderBy("timestamp")
                  .snapshots(),
              builder: (_, snapshot) {
                if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

                var docs = snapshot.data!.docs;
                return ListView(
                  children: docs.map((m) {
                    return ListTile(
                      title: Text(m["message"]),
                      subtitle: Text("${m["user"]} • ${m["timestamp"]?.toDate()}"),
                    );
                  }).toList(),
                );
              },
            ),
          ),

          // SEND MESSAGE AREA
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: messageController,
                  decoration: InputDecoration(
                    hintText: "Write a message...",
                    contentPadding: EdgeInsets.all(10),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: sendMessage,
              )
            ],
          ),
        ],
      ),
    );
  }
}
