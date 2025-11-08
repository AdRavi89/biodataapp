import 'package:flutter/material.dart';
import '../models/friend.dart';

class DetailScreen extends StatelessWidget {
  final Friend friend;

  const DetailScreen({Key? key, required this.friend}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Biodata')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue.shade100,
              backgroundImage: friend.photoUrl.isNotEmpty
                  ? NetworkImage(friend.photoUrl)
                  : null,
              child: friend.photoUrl.isEmpty
                  ? const Icon(Icons.person, size: 60, color: Colors.grey)
                  : null,
            ),
            const SizedBox(height: 20),
            Text(
              friend.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("NIM: ${friend.nim}", style: const TextStyle(fontSize: 16)),
            Text(
              "Jurusan: ${friend.major}",
              style: const TextStyle(fontSize: 16),
            ),
            const Divider(height: 30, thickness: 1.2),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Alamat: ${friend.address}",
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "No. Telepon: ${friend.phone}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
