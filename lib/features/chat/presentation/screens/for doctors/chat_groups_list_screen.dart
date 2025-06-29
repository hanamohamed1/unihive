import 'package:flutter/material.dart';
import 'package:unihive/features/chat/presentation/screens/for%20doctors/create_group_screen.dart';
import 'package:unihive/features/chat/presentation/screens/chat_screen.dart';
import 'package:unihive/features/chat/data/chat_data_manager.dart';

class ChatGroupsListScreen extends StatefulWidget {
  const ChatGroupsListScreen({super.key});

  @override
  State<ChatGroupsListScreen> createState() => _ChatGroupsListScreenState();
}

class _ChatGroupsListScreenState extends State<ChatGroupsListScreen> {
  final ChatDataManager _chatDataManager = ChatDataManager();
  List<Map<String, dynamic>> _chatGroups = [];

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  void _loadGroups() {
    setState(() {
      _chatGroups = _chatDataManager.getGroupsForDoctor('Dr. Current User');
    });
  }

  void _addGroup(Map<String, String> newGroup) {
    _chatDataManager.createGroup(
      newGroup['name']!,
      newGroup['description']!,
      'Dr. Current User',
    );

    setState(() {
      _chatGroups = _chatDataManager.getGroupsForDoctor('Dr. Current User');
    });
  }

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
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 28,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'My Created Groups',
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
                child:
                    _chatGroups.isEmpty
                        ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.group_off,
                                color: Colors.grey[400],
                                size: 80,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'You haven\'t created any groups yet.',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Create your first group to get started!',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )
                        : ListView.builder(
                          padding: const EdgeInsets.all(20),
                          itemCount: _chatGroups.length,
                          itemBuilder: (context, index) {
                            final group = _chatGroups[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: ListTile(
                                leading: const CircleAvatar(
                                  backgroundColor: Color(0xFF223A5E),
                                  child: Icon(Icons.group, color: Colors.white),
                                ),
                                title: Text(
                                  group['name']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF223A5E),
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
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  color: Color(0xFF223A5E),
                                  size: 16,
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => ChatScreen(
                                            groupName: group['name']!,
                                          ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
              ),
            ),
            // Add Group Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final result = await Navigator.push<Map<String, String>>(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreateGroupScreen(),
                      ),
                    );
                    if (result != null) {
                      _addGroup(result);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF223A5E),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Add Group',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
