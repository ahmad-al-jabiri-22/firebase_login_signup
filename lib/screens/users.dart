import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AllEmailsPage extends StatelessWidget {
  const AllEmailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: const Text('All Registered Emails'),
        backgroundColor:Color(0xffFF8F00),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No users found."));
          }

          final users = snapshot.data!.docs;

          return ListView.separated(
            itemCount: users.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final email = users[index]['email'] ?? 'No email';
              return ListTile(
                leading: const Icon(Icons.email_outlined, color: Colors.blue),
                title: Text(email),
              );
            },
          );
        },
      ),
    );
  }
}
