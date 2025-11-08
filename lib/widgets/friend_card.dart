import 'package:flutter/material.dart';
import '../models/friend.dart';
import '../screens/detail_screen.dart';
import '../screens/add_edit_screen.dart';

class FriendCard extends StatelessWidget {
  final Friend friend;
  final VoidCallback onDelete;

  const FriendCard({Key? key, required this.friend, required this.onDelete})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.blue.shade100,
          backgroundImage: friend.photoUrl.isNotEmpty
              ? NetworkImage(friend.photoUrl)
              : null,
          child: friend.photoUrl.isEmpty
              ? const Icon(Icons.person, size: 32, color: Colors.blueGrey)
              : null,
        ),
        title: Text(
          friend.name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        subtitle: Text("${friend.nim} • ${friend.major}"),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditScreen(friend: friend),
                ),
              );
            } else if (value == 'delete') {
              onDelete();
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Text('Edit')),
            const PopupMenuItem(value: 'delete', child: Text('Hapus')),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailScreen(friend: friend)),
          );
        },
      ),
    );
  }
}
