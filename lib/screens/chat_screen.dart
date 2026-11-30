
import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../theme/app_colors.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> _messages = [
    const ChatMessage(
      text: "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It's like the universe loves to surprise us when we least expect it!",
      time: '10:30 AM',
      isIncoming: true,
    ),
    const ChatMessage(
      text: 'That is so true! The little moments are usually the most special ones.',
      time: '10:32 AM',
      isIncoming: false,
    ),
    const ChatMessage(
      text: 'Exactly! We should make more time for them.',
      time: '10:33 AM',
      isIncoming: true,
    ),
  ];

  void _addMessage(String text) {
    setState(() {
      _messages.add(
        ChatMessage(
          text: text,
          time: TimeOfDay.now().format(context),
          isIncoming: false,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ChatAppBar(),

      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF181818),
          image: DecorationImage(
            image: AssetImage(
              'assets/patterns/chat_pattern.png',
            ),
            repeat: ImageRepeat.repeat,
            opacity: 0.20,
          ),
        ),

        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  return MessageBubble(
                    message: _messages[index],
                  );
                },
              ),
            ),

            MessageInput(
              onSend: _addMessage,
            ),
          ],
        ),
      ),
    );
  }
}
