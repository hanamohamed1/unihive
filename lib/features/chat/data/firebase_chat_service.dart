import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseChatService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user ID
  static String get currentUserId => _auth.currentUser?.uid ?? '';

  // Get current user name from SharedPreferences
  static Future<String> get currentUserName async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userName') ?? 'Unknown User';
  }

  // Get chat groups stream
  static Stream<QuerySnapshot> getChatGroups() {
    return _firestore.collection('chat_groups').snapshots();
  }

  // Get messages for a group
  static Stream<QuerySnapshot> getMessages(String groupId) {
    return _firestore
        .collection('group_messages')
        .where('groupId', isEqualTo: groupId)
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  // Send a message
  static Future<void> sendMessage({
    required String groupId,
    required String text,
  }) async {
    final userName = await currentUserName;
    await _firestore.collection('group_messages').add({
      'groupId': groupId,
      'senderId': currentUserId,
      'senderName': userName,
      'text': text,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // Create a new chat group
  static Future<void> createGroup(String name, String description) async {
    final user = FirebaseAuth.instance.currentUser;
    final adminName = user?.displayName ?? await currentUserName;
    
    // Check if group already exists with same name and admin
    final existingGroup = await _firestore.collection('chat_groups')
        .where('name', isEqualTo: name)
        .where('adminId', isEqualTo: currentUserId)
        .limit(1)
        .get();

    if (existingGroup.docs.isNotEmpty) {
      throw Exception('Group already exists');
    }
    
    await _firestore.collection('chat_groups').add({
      'name': name,
      'description': description,
      'adminId': currentUserId,
      'adminName': adminName,
      'members': [currentUserId],
      'memberCount': 1,
      'createdAt': Timestamp.now(),
      'uniqueKey': '${currentUserId}_${name.hashCode}',
    });
  }

  // Join a chat group
  static Future<void> joinGroup(String groupId) async {
    await _firestore.collection('chat_groups').doc(groupId).update({
      'members': FieldValue.arrayUnion([currentUserId]),
      'memberCount': FieldValue.increment(1),
    });
  }
}
