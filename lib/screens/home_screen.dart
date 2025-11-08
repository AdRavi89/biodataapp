import 'package:flutter/material.dart';
import '../models/friend.dart';
import '../widgets/friend_card.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Friend> friends = [
    Friend(
      id: '1',
      name: 'Agung Dwi Susilo',
      nim: 'G.231.22.0038',
      major: 'Teknik Informatika',
      address: 'Semarang',
      phone: '08123456789',
      photoUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/9/99/FTIK_USM_Logo.png/120px-FTIK_USM_Logo.png',
    ),
    Friend(
      id: '2',
      name: 'Samudra Firdaus',
      nim: 'G.231.22.0046',
      major: 'Teknik Informatika',
      address: 'Demak',
      phone: '08129876543',
      photoUrl: '',
    ),
  ];

  void _addOrEditFriend(Friend? friend) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddEditScreen(friend: friend)),
    );

    if (result != null && result is Friend) {
      setState(() {
        if (friend == null) {
          friends.add(result);
        } else {
          final index = friends.indexWhere((f) => f.id == friend.id);
          if (index != -1) {
            friends[index] = result;
          }
        }
      });
    }
  }

  void _deleteFriend(String id) {
    setState(() {
      friends.removeWhere((f) => f.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biodata Teman Sekelas'),
        centerTitle: true,
      ),
      body: friends.isEmpty
          ? const Center(
              child: Text(
                'Belum ada data teman.\nTekan tombol + untuk menambahkan.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: friends.length,
              itemBuilder: (context, index) {
                final friend = friends[index];
                return FriendCard(
                  friend: friend,
                  onDelete: () => _deleteFriend(friend.id),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addOrEditFriend(null),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
      ),
    );
  }
}
