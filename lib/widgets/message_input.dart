
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MessageInput extends StatefulWidget {
  final ValueChanged<String> onSend;

  const MessageInput({
    super.key,
    required this.onSend,
  });

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  final TextEditingController _controller =
  TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();

    if (text.isEmpty) return;

    widget.onSend(text);
    _controller.clear();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.inputBackground,
                  border: Border.all(
                    color: AppColors.green,
                    width: 1.2,
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Camera',
                      onPressed: () =>
                          _showMessage('Camera selected'),
                      icon: const Icon(
                        Icons.camera_alt_outlined,
                        color: AppColors.white,
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        minLines: 1,
                        maxLines: 5,
                        textCapitalization:
                        TextCapitalization.sentences,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 15,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Type a Message ...',
                          hintStyle: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding:
                          EdgeInsets.symmetric(vertical: 12),
                        ),
                        onSubmitted: (_) => _send(),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Send message',
                      onPressed: _send,
                      icon: const Icon(
                        Icons.send_outlined,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 46,
              height: 46,
              child: FloatingActionButton(
                heroTag: 'microphone_button',
                elevation: 0,
                backgroundColor: AppColors.green,
                foregroundColor: AppColors.white,
                onPressed: () =>
                    _showMessage('Microphone selected'),
                child: const Icon(Icons.mic, size: 23),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
