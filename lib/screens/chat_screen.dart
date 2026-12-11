import 'package:flutter/material.dart';
import 'package:chat_app_v1/widgets/chat_tile.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
   @override
    State<ChatScreen> createState() => _ChatScreenState();
}


class _ChatScreenState extends State<ChatScreen> {
 
  @override
  void initState() {
    super.initState();
    }
  @override
  Widget build(BuildContext context) {
    return Center( child : Container(
            child :  ChatBox(),
        ),
    );
  }
}