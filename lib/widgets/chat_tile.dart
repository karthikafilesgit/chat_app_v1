import 'package:flutter/material.dart';
import 'package:chat_app_v1/data/dummy_messages.dart';
import 'package:http/http.dart' as http;

class ChatBox extends StatelessWidget{
    const ChatBox({super.key});
    final int myUserId = 2;
    final int friendUserId = 1;

    @override
    Widget build(BuildContext context) {
        return  Container(
              decoration: BoxDecoration(
                borderRadius : BorderRadius.circular(12),
                border: Border.all(color: Color(0xFFCFD8DC), width: 1), 
              ),
              padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
              child : Column(
                   children :[ 
                        ElevatedButton(
                            onPressed: () {
                              sendMessage(
                                myUserId,
                                friendUserId,
                              );
                            },
                            child: const Text("Send"),
                          ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: dummyMessages.length,
                          itemBuilder: (context, index) {
                            final message = dummyMessages[index];

                            return ListTile(
                              title: Text(message.senderId.toString()),
                              subtitle: Text(message.content),
                            );
                          },
                        ),
                      )
                  ]
                ),
      );
    }
}
Future<void> sendMessage(
    int senderId,
    int receiverId,
) async {
  // await http.post(
  //   Uri.parse('http://192.168.0.4/fcm_test/send.php'),
  //   body: {
  //     'sender_id': senderId.toString(),
  //     'receiver_id': receiverId.toString(),
  //     'message': 'Message from Device 1',
  //   },
  // );
  final response = await http.post(
  Uri.parse('http://192.168.0.4/fcm_test/send.php'),
  body: {
    'sender_id': senderId.toString(),
    'receiver_id': receiverId.toString(),
    'message': 'Message from Device 1',
  },
);

print(response.statusCode);
print(response.body);
}
