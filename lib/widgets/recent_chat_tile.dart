import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sumeeb_chat/data/cubits/contacts-cubit/contacts_cubit.dart';
import 'package:sumeeb_chat/data/models/recent-chat/recent_chat.dart';
import 'package:sumeeb_chat/widgets/timeago.dart';
import '../data/models/user/user_model.dart';
import 'package:intl/intl.dart';

class RecentChatTile extends StatelessWidget {
  final RecentChatModel recentChat;
  final void Function(AppUser) onTap;
  const RecentChatTile({
    super.key,
    required this.recentChat,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    print("MESSAGE COUNT: ${recentChat.messageCount}");
    final contacts = context.read<ContactsCubit>().state.mappedContacts;
    late final AppUser user;
    if (contacts.containsKey(recentChat.user.id)) {
      print("FOUND USER IN YOUR CONTACTS");
      user = contacts[recentChat.user.id]!;
    }
    return ListTile(
      leading: CircleAvatar(
        child: recentChat.user.profilePhoto != null
            ? recentChat.user.profilePhoto!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(70),
                      child: Image.network(recentChat.user.profilePhoto!),
                    )
                  : Text(
                      user.disPlayName[0],
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    )
            : Text(
                user.disPlayName[0],
                style: TextStyle(
                  color: Theme.of(context).colorScheme.surface,
                  fontSize: 22,
                ),
              ),
      ),
      title: Text(user.disPlayName.isNotEmpty ? user.disPlayName : user.name),
      subtitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 200,
            child: Text(
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontStyle: FontStyle.italic),
              recentChat.status == 'sent'
                  ? recentChat.type == 'image'
                        ? "✔ 🖼️ ${recentChat.message.isEmpty ? 'Photo' : recentChat.message}"
                        : recentChat.type == 'video'
                        ? "✔ 🎬 ${recentChat.message.isEmpty ? 'Video' : recentChat.message}"
                        : recentChat.type == 'file'
                        ? "✔ 📄 ${recentChat.message.isEmpty ? 'File' : recentChat.message}"
                        : recentChat.type == 'audio'
                        ? "✔ 🎙️ ${recentChat.message.isEmpty ? 'Voice note' : recentChat.message}"
                        : "✔ ${recentChat.message}"
                  : recentChat.message,
            ),
          ),
          Text(
            formatMessageTime(recentChat.date),
            style: TextStyle(fontSize: 11, color: Colors.grey[80]),
          ),
        ],
      ),
      trailing: recentChat.status == 'sent'
          ? null
          : recentChat.messageCount != "0"
          ? Container(
              // padding: EdgeInsets.all(1),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.amber,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  recentChat.messageCount,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          : SizedBox(),

      onTap: () => onTap(recentChat.user),
    );
  }
}
