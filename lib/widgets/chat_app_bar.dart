
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ChatAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.green,
      foregroundColor: AppColors.white,
      elevation: 0,
      toolbarHeight: 76,
      titleSpacing: 0,
      leadingWidth: 52,
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.arrow_back),
      ),
      title: Row(
        children: [
          const CircleAvatar(
            radius: 21,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              color: AppColors.green,
              size: 28,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Abdallah Khalifa',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'online',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Voice call',
          onPressed: () => _showAction(context, 'Voice call'),
          icon: const Icon(Icons.call_outlined),
        ),
        IconButton(
          tooltip: 'Video call',
          onPressed: () => _showAction(context, 'Video call'),
          icon: const Icon(Icons.videocam_outlined),
        ),
        PopupMenuButton<String>(
          onSelected: (value) => _showAction(context, value),
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: 'View contact',
              child: Text('View contact'),
            ),
            PopupMenuItem(
              value: 'Search',
              child: Text('Search'),
            ),
            PopupMenuItem(
              value: 'Mute notifications',
              child: Text('Mute notifications'),
            ),
          ],
        ),
      ],
    );
  }

  void _showAction(BuildContext context, String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$action selected')),
    );
  }
}
