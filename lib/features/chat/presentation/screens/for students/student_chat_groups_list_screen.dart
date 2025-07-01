import 'package:flutter/material.dart';
import 'package:unihive/features/chat/presentation/screens/chat_screen.dart';
import 'package:unihive/features/chat/data/firebase_chat_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class StudentChatGroupsListScreen extends StatefulWidget {
  const StudentChatGroupsListScreen({super.key});

  @override
  State<StudentChatGroupsListScreen> createState() =>
      _StudentChatGroupsListScreenState();
}

class _StudentChatGroupsListScreenState
    extends State<StudentChatGroupsListScreen> {
  final Stream<QuerySnapshot> _groupsStream =
      FirebaseChatService.getChatGroups();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF1A2B47,
      ), // Dark background for top section
      body: SafeArea(
        child: Column(
          children: [
            // Top section with UniHive and back button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  const Text(
                    'Unihive chats',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            // Separated body section for chat groups list
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white, // White background for the body content
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: StreamBuilder<QuerySnapshot>(
                  stream: _groupsStream,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final chatGroups = snapshot.data!.docs.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      return {
                        'id': doc.id,
                        'name': data['name'] ?? 'Unnamed Group',
                        'description': data['description'] ?? 'No description',
                        'createdBy': data['createdBy'] ?? 'Unknown',
                        'memberCount': data['members']?.length ?? 0,
                        'isJoined': data['members']?.contains(
                                FirebaseAuth.instance.currentUser?.uid) ??
                            false,
                      };
                    }).toList();

                    if (chatGroups.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chat_bubble_outline,
                              color: Colors.grey[400],
                              size: 80,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No chat groups available yet',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40.0,
                              ),
                              child: Text(
                                'Please wait for a doctor to create a chat group and add you to it',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: chatGroups.length,
                      itemBuilder: (context, index) {
                        final group = chatGroups[index];
                        final isJoined = group['isJoined'] as bool;
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: isJoined
                                  ? const Color(0xFF223A5E)
                                  : Colors.grey[400],
                              child: Icon(
                                isJoined ? Icons.group : Icons.group_add,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              group['name']!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: isJoined
                                    ? const Color(0xFF223A5E)
                                    : Colors.grey[700],
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  group['description']!,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text(
                                      'Created by: ${group['createdBy']}',
                                      style: TextStyle(
                                        color: Colors.grey[500],
                                        fontSize: 12,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                    const Spacer(),
                                    Icon(
                                      Icons.person,
                                      size: 12,
                                      color: Colors.grey[500],
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${group['memberCount'] ?? 1} member${(group['memberCount'] ?? 1) > 1 ? 's' : ''}',
                                      style: TextStyle(
                                        color: Colors.grey[500],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ChatScreen(
                                      groupId: group['id']!,
                                      groupName: group['name']!,
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF223A5E),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text(
                                'View',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    groupId: group['id']!,
                                    groupName: group['name']!,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
