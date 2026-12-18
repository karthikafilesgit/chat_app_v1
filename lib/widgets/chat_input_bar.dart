import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatInputBar extends StatefulWidget{
    final Future<void> Function(String message) onSend;
    const ChatInputBar({
        super.key,
        required this.onSend,
        });

    @override
    State<ChatInputBar> createState() => _ChatInputBar();
}

class _ChatInputBar extends State<ChatInputBar>{
    final TextEditingController _controller = TextEditingController();

    bool _isSending = false;

    Future<void> _sendMessage() async{
        final message = _controller.text.trim();

        if(message.isEmpty || _isSending) return;

        setState((){
            _isSending = true;
        });

        try{
            await widget.onSend(message);
            
            _controller.clear();
        }catch (e) {
            debugPrint('Message not sent : $e');
        }finally{
            if(mounted){
                setState((){
                    _isSending = false;
                });
            }
        }
    }

    @override
    void dispose(){
        _controller.dispose();
        super.dispose();
    }

    @override
    Widget build(BuildContext context){

        return Padding(
            padding : const EdgeInsets.all(10),
            child : Row(
                children : [
                    Expanded(
                        child : TextField(
                            controller : _controller,
                            minLines : 1,
                            maxLines : 4,
                            textCapitalization : TextCapitalization.sentences,
                            decoration : InputDecoration(
                                hintText : 'Type ....',
                                filled : true,
                                fillColor : Theme.of(context)
                                            .colorScheme
                                            .surfaceContainerHighest,
                                contentPadding : const EdgeInsets.symmetric(
                                    horizontal : 16,
                                    vertical : 12
                                ),
                                border : OutlineInputBorder(
                                    borderRadius : BorderRadius.circular(10),
                                    borderSide : BorderSide.none
                                )
                            )
                        )
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                          onPressed: _isSending ? null : _sendMessage,
                          child: const Text("Send"),
                      ),
                ]
            )
        );

    }

}