import 'package:flutter/material.dart';
import '../data/mock_data.dart';

/// Screen 5: Notifications & Alerts screen (in-app demo alerts).
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Notifications',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              if (state.unreadCount > 0)
                TextButton(
                  onPressed: state.markAllRead,
                  child: const Text('Mark all read'),
                ),
            ],
          ),
          body: state.notifications.isEmpty
              ? const Center(child: Text('No notifications yet.'))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.notifications.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final n = state.notifications[index];
                    return Card(
                      color: n.isRead
                          ? Colors.white
                          : const Color(0xFFF0FDFA),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: n.isRead
                              ? const Color(0xFFF1F5F9)
                              : const Color(0xFFCCFBF1),
                          child: Icon(
                            n.icon,
                            color: n.isRead
                                ? const Color(0xFF64748B)
                                : const Color(0xFF0F766E),
                          ),
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                n.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Text(
                              n.timeAgo,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            n.message,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
