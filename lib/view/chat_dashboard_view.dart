import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_router.dart';
import '../modal/viewmodels/auth_viewmodel.dart';
import '../modal/viewmodels/chat_viewmodel.dart';


class ChatDashboardView extends StatelessWidget {
  const ChatDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final chatsVm = context.watch<ChatViewModel>();
    final authVm = context.read<AuthViewModel>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_comment_rounded),
            onPressed: chatsVm.addMockMessageOnTop,
            tooltip: 'Add mock',
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () async {
              await authVm.logout();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, AppRouter.login, (_) => false);
              }
            },
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: chatsVm.chats.length,
        separatorBuilder: (_, __) => Divider(height: 1, color: cs.outlineVariant),
        itemBuilder: (context, index) {
          final c = chatsVm.chats[index];
          return ListTile(
            leading: CircleAvatar(child: Text(c.name.characters.first)),
            title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text(c.lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: Text(_timeLabel(c.time), style: Theme.of(context).textTheme.bodySmall),
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRouter.chatDetail,
                arguments: {'id': c.id, 'name': c.name},
              );
            },

          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: chatsVm.addMockMessageOnTop,
        child: const Icon(Icons.chat_rounded),
      ),
    );
  }

  String _timeLabel(DateTime t) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(t.year, t.month, t.day);
    if (date == today) {
      final h = t.hour.toString().padLeft(2, '0');
      final m = t.minute.toString().padLeft(2, '0');
      return '$h:$m';
    }
    return '${t.day}/${t.month}/${t.year % 100}';
  }
}
